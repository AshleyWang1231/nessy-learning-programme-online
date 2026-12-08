# Reading & Spelling migration plan

**Goal:** Provide a simpler, modern-course entry while retaining runnable legacy games, then establish validated data and progress integration.

**Architecture:** A static course shell reads a compact index derived from the observed 4.0.2 course data. The legacy Ruffle host remains independently runnable. Lesson correspondence is only presented where supported; starting the old programme is not reported as opening a specific lesson. Later modules must establish actual Flash launch, question, and result contracts before connecting them.

**Module 1:** Add and test a 10-island, 100-lesson directory with navigation, accessible selection and an explicit legacy-game launch. Preserve legacy player and save storage. Verify desktop and mobile, legacy boot, then deploy to the user's Pages repository.

**Module 2:** Test a selected Brain Drain question translation and completion event in isolation; document unsupported question types, do not call it complete until a full play/save/reload path is verified.

**Following modules:** Map remaining course activities to supported legacy games, validate every new question's compatibility, add progress and rewards with real completion events, and deploy each verified module. Keep unrelated products outside the navigation.
