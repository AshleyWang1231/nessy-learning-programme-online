class app.bdc.nlp.data.ApplicationData
{
   static var FULLSCREEN;
   static var GAMES_RSI_CURR_CATEGORY;
   static var GAMES_RSI_CURR_WORDLIST;
   static var QUALITY_TEST_RESULT;
   static var QUICK_LINKS_DATA;
   static var USEFUL_STUFF_OPEN;
   static var USER_ID;
   static var USER_NAME;
   static var USER_PROFILE_DATABASE_PATH;
   static var USER_ROLE;
   static var _o_INSTANCE;
   static var DEFAULT_LOGGED_IN_HINTS_TEXT = "";
   static var DEFAULT_LOGGED_OUT_HINTS_TEXT = "";
   static var PROGRAM_VERSION_TYPE_HOME = "home";
   static var PROGRAM_VERSION_TYPE_NETWORK = "network";
   static var PROGRAM_VERSION_TYPE_DEMO = "demo";
   static var PROGRAM_VERSIONS = [{type:PROGRAM_VERSION_TYPE_HOME,code:"00101100"},{type:PROGRAM_VERSION_TYPE_NETWORK,code:"10010111"},{type:PROGRAM_VERSION_TYPE_DEMO,code:"11011100"}];
   static var PROGRAM_VERSION_TYPE = "";
   static var INITIALIZED = false;
   static var ACCESSED_NESSY_FAIR_DURING_SESSION = false;
   static var USER_PROFILE_EXT = "usr";
   static var MANAGER_PROFILE_EXT = "mng";
   static var TEMP_PROFILE_EXT = "tmp";
   static var CONFIG_PATH = "system/data/config-course.xml";
   static var RECENT_USERS_SHARED_OBJECT_FILENAME = "recentUsers_test_0002";
   static var REGISTRY_TYPE = 3;
   static var REGISTRY_PATH = "SOFTWARE\\Net Educational Systems\\Nessy Learning Programme";
   static var REGISTRY_KEY_SAVE_LOCATION = "SaveLocation";
   static var UNFOUND_SHARE_LOCATION = null;
   static var TYPING_PANEL_COLOR_DEFUALT = 65535;
   static var TYPING_TEXT_COLOR_DEFUALT = 0;
   static var TEXT_SIZE_DEFUALT = 1;
   static var PROGRAM_VERSION = "4.0.0";
   static var SKELETON_KEY = "unlochnessy";
   static var LICENCES = [{key:"default",licenceSize:"3"},{key:"funkymonkey",licenceSize:"5"},{key:"messynessy",licenceSize:"10"},{key:"hairything",licenceSize:"30"},{key:"ilikelepants",licenceSize:"50"},{key:"chumpfufu",licenceSize:"50"},{key:"bigsnorter",licenceSize:"Site"}];
   static var NESSY_CHALLENGE_ONE_ISLAND_COMPLETION_PERCENTAGE = 80;
   static var FEATURES = [];
   static var SHORTCUT_KEYS = [];
   static var USER_ROLE_NAME = "user";
   static var MANAGER_ROLE_NAME = "manager";
   static var TEMP_ROLE_NAME = "temp";
   static var AUTO_PLAY_MEDIA = true;
   static var SHOW_TRICKY_RECORDS_FIRST = false;
   static var ALLOW_CERTIFICATE = false;
   static var BUY_CARD_GAMES_LINK = "";
   static var DEBUG = true;
   static var DEBUG_CORE = true;
   static var INIT_REVEAL_FADE_TIME = 1;
   static var DISABLE_SCREEN_FADE_TIME = 0.5;
   static var IMAGE_FLOW_THUMBS_ON_DISPLAY = 10;
   static var KEEP_ASPECT_RATIO = false;
   static var MAX_NUGGETS = 999999;
   static var RECORDING_STUDIO_ON_DEFAULT = true;
   static var BACKUP_DEFAULT = true;
   static var USEFUL_STUFF_OPEN_DEFUAULT = true;
   static var PROFILE_DATABASE_LOCATION = "";
   static var PROFILE_DATABASE_BACKUP_LOCATION = "";
   static var TEMPLATE_CONFIG_DATABASE_PATH = "";
   static var CONFIG_DATABASE_PATH = "";
   static var TEMPLATE_RECORDING_STUDIO_DATABASE_PATH = "";
   static var TEMPLATE_PROFILE_DATABASE_PATH = "";
   static var TEMPLATE_USERS_DATABASE_PATH = "";
   static var USERS_DATABASE_PATH = "";
   static var TEMP_FOLDER_PATH = "temp";
   static var PDF_LOCATION = "";
   static var USER_ICONS = [];
   static var SYSTEM_XML_CONFIG_PATHS = [];
   static var RESOURCE_PATHS = [];
   static var LOGGED_IN = false;
   static var EDITING_PROFILE = false;
   static var NUGGETS_PER_SCORE = [1,1,2,3,4,5,6,7,8,9,10];
   static var OS = "";
   static var OS_MAC = "mac";
   static var OS_WINDOWS = "windows";
   static var OS_LINUX = "linux";
   static var ALLOW_MAC_OS = true;
   static var ALLOW_WINDOWS_OS = true;
   static var ALLOW_LINUX_OS = false;
   static var MEDIA_SWF = "swf";
   static var MEDIA_VIDEO = "video";
   static var MEDIA_PDF = "pdf";
   static var RESOURCE_BOOKS = "books";
   static var RESOURCE_CARD_GAMES = "cardGames";
   static var RESOURCE_MNEMONIC_STRATEGIES = "mnemonicStrategies";
   static var RESOURCE_PHONIC_SOUNDS = "phonicSounds";
   static var RESOURCE_RULES = "rules";
   static var RESOURCE_WORD_ENDINGS = "wordEndings";
   static var RESOURCE_WORK_SHEETS = "workSheets";
   static var RESOURCE_VIDEOS = "videos";
   static var RESOURCE_PDFS = "pdfs";
   static var LESSON_TYPE_READING = "reading";
   static var LESSON_TYPE_SPELLING = "spelling";
   static var LESSON_TYPE_READING_AND_SPELLING = "readingSpelling";
   static var XML_ISLANDS = "islands";
   static var XML_TRICKY_MOUNTAIN = "trickyMountain";
   static var XML_WRITING_BEACH = "writingBeach";
   static var XML_GAME_REPORT = "gameReport";
   static var XML_WORDLISTS = "wordLists";
   static var XML_USER_WORDLISTS = "userWordLists";
   static var XML_SWEAR_LIST = "swearList";
   static var XML_RESOURCES = "resources";
   static var XML_PHONIC_SOUNDS = "phonicSounds";
   static var XML_TRICKY_WORDS = "trickyWords";
   static var XML_ISLAND_PDFS_1 = "islandPDFs1";
   static var XML_ISLAND_PDFS_2 = "islandPDFs2";
   static var XML_ISLAND_PDFS_3 = "islandPDFs3";
   static var XML_ISLAND_PDFS_4 = "islandPDFs4";
   static var XML_ISLAND_PDFS_5 = "islandPDFs5";
   static var XML_ISLAND_PDFS_6 = "islandPDFs6";
   static var XML_ISLAND_PDFS_7 = "islandPDFs7";
   static var XML_ISLAND_PDFS_8 = "islandPDFs8";
   static var XML_ISLAND_PDFS_9 = "islandPDFs9";
   static var XML_ISLAND_PDFS_10 = "islandPDFs10";
   static var XML_WRITING_BEACH_PDFS = "writingBeachPDFs";
   static var XML_TRICKY_MOUNTAIN_PDFS = "trickyMountainPDFs";
   static var FEATURE_MASTER_MENU = "masterMenu";
   static var FEATURE_PROFILE_CONTROL = "profileControl";
   static var FEATURE_HOME = "home";
   static var FEATURE_HOME_NESSY_CHALLENGE = "homeNessyChallenge";
   static var FEATURE_ISLANDS = "islands";
   static var FEATURE_NUGGET_CAVE = "nuggetCave";
   static var FEATURE_GAME_REPORT = "gameReport";
   static var FEATURE_NESSY_FAIR = "nessyFair";
   static var FEATURE_TRICKY_MOUNTAIN = "trickyMountain";
   static var FEATURE_WRITING_BEACH = "writingBeach";
   static var FEATURE_RECORDS_STUDENT = "recordsStudent";
   static var FEATURE_RECORDS_TEACHER = "recordsTeacher";
   static var FEATURE_SETTINGS = "settings";
   static var FEATURE_ABOUT = "about";
   static var FEATURE_MEDIA_SCREEN = "mediaScreen";
   static var FEATURE_RECORDING_STUDIO = "recordingStudio";
   static var FEATURE_HELP = "help";
   static var FEATURE_GAMES_RSI = "gamesRSI";
   static var FEATURE_ANIMATION_LIST_RSI = "animationListRSI";
   static var FEATURE_IMAGE_FLOW_RSI = "imageFlowRSI";
   static var FEATURE_TEMPLATE = "template";
   static var FEATURE_TEMPLATE_GAME = "templateGame";
   static var FEATURE_NESSY_CHALLENGE = "nessyChallenge";
   static var FEATURE_HOT_FEET = "hotFeet";
   static var FEATURE_SNAP = "snap";
   static var FEATURE_JIG_SORE = "jigSore";
   static var FEATURE_GORILLA_TICKLER = "gorillaTickler";
   static var FEATURE_HORSING_AROUND = "horsingAround";
   static var FEATURE_FISH_FOOD = "fishFood";
   static var FEATURE_CHIMP_FU = "chimpFu";
   static var FEATURE_BRAIN_DRAIN = "brainDrain";
   static var FEATURE_GLYNN_GOES_FISHING = "glynnGoesFishing";
   static var FEATURE_WETKIPPER = "wetKipper";
   static var FEATURE_HANDSOFFMYBANANAS = "handsOffMyBananas";
   static var FEATURE_GOALRILLA = "goalrilla";
   static var FEATURE_ICE_ICE_HAIRY = "iceIceHairy";
   static var FEATURE_NORMAN = "norman";
   static var _s_CLASS_NAME = "app.bdc.nlp.data.ApplicationData";
   function ApplicationData()
   {
   }
   static function getInstance()
   {
      if(_o_INSTANCE == undefined)
      {
         _o_INSTANCE = new app.bdc.nlp.data.ApplicationData();
      }
      return _o_INSTANCE;
   }
   static function initialize(callback)
   {
      var _loc1_ = getOS();
      var _loc2_;
      if(_loc1_ == null)
      {
         app.bdc.nlp.utils.MessageDisplay.reportError(_s_CLASS_NAME,"initialize","Sorry, operating system is not supported.","The user\'s operating system is not supported.");
      }
      else
      {
         OS = _loc1_;
         _loc2_ = function(data)
         {
            if(data == null)
            {
               app.bdc.nlp.utils.MessageDisplay.reportError(_s_CLASS_NAME,"initialize","Sorry, initialization data was not available.",CONFIG_PATH + " was not found.");
               callback();
               return undefined;
            }
            app.bdc.nlp.data.xml_parsers.ConfigParser.populateApplicationData(data);
            callback();
         };
         com.ccontrol.load.XMLLoader.load(app.bdc.nlp.shell.ZincShellBase.staticMakeAbsolutePath(CONFIG_PATH),_loc2_);
      }
   }
   static function getGameData()
   {
      var _loc3_ = [];
      var _loc2_ = 0;
      var _loc1_ = 0;
      while(_loc1_ < FEATURES.length)
      {
         if(FEATURES[_loc1_].game)
         {
            _loc3_[_loc2_] = {};
            _loc3_[_loc2_].name = FEATURES[_loc1_].name;
            _loc3_[_loc2_].data = FEATURES[_loc1_].gameData;
            _loc2_ += 1;
         }
         _loc1_ += 1;
      }
      return _loc3_;
   }
   static function getShortcutKey(location)
   {
      var _loc1_ = 0;
      while(_loc1_ < SHORTCUT_KEYS.length)
      {
         if(SHORTCUT_KEYS[_loc1_].location == location)
         {
            return SHORTCUT_KEYS[_loc1_].key;
         }
         _loc1_ += 1;
      }
      return null;
   }
   static function getResource(resourceType, name, callback)
   {
      app.bdc.nlp.data.Resources.getResource(resourceType,name,callback);
   }
   static function getWordList(name, listTypeLocation, packageName, callback)
   {
      app.bdc.nlp.data.WordLists.getWordList(name,listTypeLocation,packageName,callback);
   }
   static function getXMLPath(xmlRef)
   {
      var _loc1_ = 0;
      while(_loc1_ < SYSTEM_XML_CONFIG_PATHS.length)
      {
         if(SYSTEM_XML_CONFIG_PATHS[_loc1_].name == xmlRef)
         {
            return SYSTEM_XML_CONFIG_PATHS[_loc1_].path;
         }
         _loc1_ += 1;
      }
      return null;
   }
   static function getOS()
   {
      var _loc1_ = "windows";
      if(_loc1_.indexOf(OS_MAC) != -1 && ALLOW_MAC_OS)
      {
         return OS_MAC;
      }
      if(_loc1_.indexOf(OS_WINDOWS) != -1 && ALLOW_WINDOWS_OS)
      {
         return OS_WINDOWS;
      }
      if(_loc1_.indexOf(OS_LINUX) != -1 && ALLOW_LINUX_OS)
      {
         return OS_LINUX;
      }
      return null;
   }
   static function getCustomGameData(wordListName, xmlPath, callback)
   {
      var _loc4_;
      var _loc3_;
      var _loc2_ = function(data)
      {
         var _loc1_;
         if(data == null)
         {
            app.bdc.nlp.utils.MessageDisplay.reportError(_s_CLASS_NAME,"getCustomGameData","",xmlPath + " was not found.");
            callback(null);
            return undefined;
         }
         _loc1_ = app.bdc.nlp.data.xml_parsers.CustomGameParser.getCustomGameData(wordListName,data);
         if(_loc1_.words == undefined || _loc1_.words.length == 0)
         {
            _loc1_.words = null;
         }
         if(_loc1_.sentences == undefined || _loc1_.sentences.length == 0)
         {
            _loc1_.sentences = null;
         }
         callback(_loc1_.words,_loc1_.sentences,_loc1_.customXML);
      };
      com.ccontrol.load.XMLLoader.load(xmlPath,_loc2_);
   }
   static function getFeatureDebugStateByFeatureName(featureName)
   {
      if(!DEBUG)
      {
         return false;
      }
      if(featureName == app.bdc.nlp.NLP.FEATURE_CORE)
      {
         return DEBUG_CORE;
      }
      var _loc1_ = 0;
      while(_loc1_ < FEATURES.length)
      {
         if(FEATURES[_loc1_].name == featureName)
         {
            return FEATURES[_loc1_].debug;
         }
         _loc1_ += 1;
      }
   }
   static function getFeatureIndexByFeatureName(featureName)
   {
      var _loc1_ = 0;
      while(_loc1_ < FEATURES.length)
      {
         if(FEATURES[_loc1_].name == featureName)
         {
            return _loc1_;
         }
         _loc1_ += 1;
      }
      return null;
   }
   static function getFeatureNameByConnectionId(connectionId)
   {
      if(connectionId == app.bdc.nlp.NLP.CORE_CONNECTION_ID)
      {
         return app.bdc.nlp.NLP.FEATURE_CORE;
      }
      var _loc1_ = 0;
      while(_loc1_ < FEATURES.length)
      {
         if(FEATURES[_loc1_].connectionId == connectionId)
         {
            return FEATURES[_loc1_].name;
         }
         _loc1_ += 1;
      }
      return null;
   }
   static function getConnectionIdByFeatureName(featureName)
   {
      var _loc1_ = 0;
      while(_loc1_ < FEATURES.length)
      {
         if(FEATURES[_loc1_].name == featureName)
         {
            return FEATURES[_loc1_].connectionId;
         }
         _loc1_ += 1;
      }
      return null;
   }
   static function getAllFeatureNames()
   {
      var _loc2_ = [];
      var _loc1_ = 0;
      while(_loc1_ < FEATURES.length)
      {
         _loc2_[_loc1_] = FEATURES[_loc1_].name;
         _loc1_ += 1;
      }
      return _loc2_;
   }
   static function getResourcePath(resourceName)
   {
      var _loc1_ = 0;
      while(_loc1_ < RESOURCE_PATHS.length)
      {
         if(RESOURCE_PATHS[_loc1_].name == resourceName)
         {
            return RESOURCE_PATHS[_loc1_].path;
         }
         _loc1_ += 1;
      }
      return null;
   }
}
