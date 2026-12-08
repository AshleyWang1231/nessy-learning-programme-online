"""Generate the public course directory from the locally observed course CSV."""
import csv
import json
import re
import sys
from pathlib import Path

if len(sys.argv) != 2:
    raise SystemExit('Usage: python scripts/build-course-index.py <curriculum-stages.csv>')

islands = {}
with Path(sys.argv[1]).open(encoding='utf-8-sig', newline='') as f:
    for row in csv.DictReader(f):
        island = int(re.fullmatch(r'Island (\d+)', row['island']).group(1))
        number, name = re.fullmatch(r'Lesson (\d+):\s*(.+)', row['lesson']).groups()
        number = int(number)
        group = islands.setdefault(island, {})
        lesson = group.setdefault(number, {'number': number, 'name': name, 'journeys': {}})
        journey = row['journey']
        lesson['journeys'].setdefault(journey, []).append({'id': int(row['stage_id']), 'name': row['stage'], 'learningType': row['learning_type']})

output = {'source': 'Reading & Spelling en-GB course data 4.0.2', 'islands': []}
for island, lessons in sorted(islands.items()):
    items = []
    for number, lesson in sorted(lessons.items()):
        lesson['journeys'] = [{'name': k, 'stages': v} for k, v in lesson['journeys'].items()]
        items.append(lesson)
    output['islands'].append({'number': island, 'lessons': items})
Path('course-index.json').write_text(json.dumps(output, ensure_ascii=False, indent=2)+'\n', encoding='utf-8')
