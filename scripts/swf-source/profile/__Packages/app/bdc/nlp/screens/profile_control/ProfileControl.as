class app.bdc.nlp.screens.profile_control.ProfileControl extends app.bdc.nlp.screens.ScreenBase implements app.bdc.nlp.screens.IScreen
{
   var _bInitiated;
   var _fWordListSyncEvent;
   var _oAdmin;
   var _oAppModel;
   var _oAppShell;
   var _oDialogs;
   var _oDummyModel;
   var _oDummyShell;
   var _oGroupManagement;
   var _oLoginScreen;
   var _oProfileScreen;
   var _oSearchScreen;
   var _oTabSetGeneral;
   var adminLoggedIn;
   var admin_mc;
   var backToLogin_btn;
   var currentGroupIdToEdit;
   var currentGroupNameToEdit;
   var currentScreen;
   var currentScreenClass;
   var dialogs_mc;
   var gotoAndStop;
   var groupManagement_mc;
   var imNew_btn;
   var justPlay_btn;
   var login_mc;
   var profileLocation;
   var profile_mc;
   var search_mc;
   var soRecentUsers;
   var startHere_btn;
   var userName;
   var welcomeMessage_tf;
   static var PROFILE_SYNC;
   static var NUMBER_RECENT_USERS = 5;
   static var CONNECTION_ID = "VTKCR3FL";
   static var SCREEN_PROFILE = "profile";
   static var SCREEN_LOGIN = "login";
   static var SCREEN_SEARCH = "search";
   static var SCREEN_GROUP_MANAGEMENT = "groupManagement";
   static var SCREEN_ADMIN_OVERLAY = "admin";
   static var EVENT_CONFIRMATION = "onConfirmation";
   static var CONFIRMATION_YES = "yes";
   static var CONFIRMATION_NO = "no";
   static var EMPTY_PASSWORD = "to be confirmed";
   static var WORDLIST_SYNC_EVENT = "wordlistSyncEvent";
   static var _s_CLASS_NAME = "app.bdc.nlp.screens.profile_control.ProfileControl";
   static var _s_FRAME_LOGIN = "login";
   static var _s_FRAME_PROFILE = "profile";
   static var _s_FRAME_SEARCH = "search";
   static var _s_FRAME_GROUP_MANAGEMENT = "groupManagement";
   static var _s_FEATURE_HOME_ISLANDS = "home";
   static var _s_FEATURE_HOME_NESSY_CHALLENGE = "homeNessyChallenge";
   static var _s_FEATURE_MEDIA_SCREEN = "mediaScreen";
   static var _s_BUTTON_MESSAGE_NEW_PROFILE = "create a new profile";
   static var _s_BUTTON_MESSAGE_JUST_PLAY = "play without creating a profile";
   static var _s_BUTTON_MESSAGE_INTRO_VIDEO = "watch the intro video";
   static var _s_BUTTON_MESSAGE_LOGIN = "go back to login";
   static var _s_XML_WORDLISTS = "wordLists";
   function ProfileControl()
   {
      super();
      this._oDummyModel = new app.bdc.nlp.screens.profile_control.ProfileControlDummyModel(this);
      this._oDummyShell = new app.bdc.nlp.screens.profile_control.ProfileControlDummyShell(this);
      this.$initialize(CONNECTION_ID,this._oDummyModel,this._oDummyShell);
   }
   function getDummyConfigureObject()
   {
      return undefined;
   }
   function updateTabbing(apply)
   {
      apply = apply != undefined ? apply : false;
      this._oAppModel.removeTabSet(this._oAppModel.tabsetProfileGeneral);
      if(apply)
      {
         this._oTabSetGeneral = new com.ccontrol.accessibility.TabSet(this._oAppModel.tabsetProfileGeneral);
         this._oTabSetGeneral.addItem(this.imNew_btn,"I\'m new","Click to create a new profile");
         this._oTabSetGeneral.addItem(this.justPlay_btn,"Just Play","Click to enter without creating a profile");
         this._oTabSetGeneral.addItem(this.startHere_btn,"Watch Trailer","Click to watch the trailer video");
         this._oAppModel.addTabSet(this._oTabSetGeneral,this._oAppModel.tabsetProfileGeneral);
      }
   }
   function showBackToLoginButton(show)
   {
      show = show != undefined ? show : true;
      this.backToLogin_btn._visible = show;
   }
   function enterAdmin()
   {
      this.updateTabbing(true);
      this._oDialogs.showDialog();
      this.adminLoggedIn = true;
      this._oDialogs.loggedIn = true;
      this._oAdmin.loggedIn = true;
      this._oLoginScreen.loggedIn = true;
      this._oProfileScreen.loggedIn = true;
      this._oSearchScreen.loggedIn = true;
      this._oGroupManagement.loggedIn = true;
   }
   function requestChangeAdminPassword()
   {
      this.updateTabbing(false);
      this._oDialogs.showDialog(app.bdc.nlp.screens.profile_control.Dialogs.CHANGE_ADMIN_PASSWORD);
   }
   function adminPasswordChanged()
   {
      this.updateTabbing(true);
      this._oDialogs.showDialog();
   }
   function requestLoginToAdmin()
   {
      this.updateTabbing(false);
      this._oDialogs.showDialog(app.bdc.nlp.screens.profile_control.Dialogs.ADMIN_PASSWORD);
   }
   function requestLogoutFromAdmin()
   {
      this.updateTabbing(true);
      this._oDialogs.showDialog();
      this.adminLoggedIn = false;
      this._oDialogs.loggedIn = false;
      this._oAdmin.loggedIn = false;
      this._oLoginScreen.loggedIn = false;
      this._oProfileScreen.loggedIn = false;
      this._oSearchScreen.loggedIn = false;
      this._oGroupManagement.loggedIn = false;
      this.openScreen(SCREEN_LOGIN);
   }
   function requestAccountLogin(name, profileLoc)
   {
      this.userName = name;
      this.profileLocation = profileLoc;
      this.updateTabbing(false);
      this._oDialogs.showDialog(app.bdc.nlp.screens.profile_control.Dialogs.ACCOUNT_LOGIN);
   }
   function allowAccountLogin()
   {
      this.updateTabbing(true);
      this._oDialogs.showDialog();
      if(this.currentScreen == SCREEN_LOGIN)
      {
         this._oLoginScreen.allowAccountLogin();
      }
      else if(this.currentScreen == SCREEN_SEARCH)
      {
         this._oSearchScreen.allowAccountLogin();
      }
   }
   function syncWordlists(userDBLocation)
   {
      var oScope = this;
      var _loc12_ = function(data)
      {
         var _loc7_ = oScope._oAppShell.getWordListsProgress(userDBLocation);
         if(data == null)
         {
            oScope.$error(_s_CLASS_NAME,"$syncWordlists","",oScope.sXMLPath + " was not found.");
            return undefined;
         }
         var _loc10_ = new Array();
         var _loc8_ = app.bdc.nlp.data.xml_parsers.WordListsParser.getWordListData(data);
         var _loc6_ = 0;
         var _loc9_;
         var _loc3_;
         var _loc5_;
         var _loc2_;
         var _loc1_;
         var _loc4_;
         while(_loc6_ < _loc8_.listTypes.length)
         {
            _loc9_ = _loc8_.listTypes[_loc6_].type;
            if(_loc9_ != "trickyWords")
            {
               _loc3_ = 0;
               while(_loc3_ < _loc8_.listTypes[_loc6_].wordlists.length)
               {
                  _loc5_ = _loc8_.listTypes[_loc6_].wordlists[_loc3_];
                  _loc2_ = false;
                  _loc1_ = 0;
                  while(_loc1_ < _loc7_.result.records.length)
                  {
                     _loc4_ = _loc7_.result.records[_loc1_];
                     _loc2_ = _loc4_.wordListName == _loc5_.name;
                     if(_loc2_)
                     {
                        break;
                     }
                     _loc1_ = _loc1_ + 1;
                  }
                  if(_loc2_ == false)
                  {
                     _loc10_.push(_loc5_.name);
                  }
                  _loc3_ = _loc3_ + 1;
               }
            }
            _loc6_ = _loc6_ + 1;
         }
         if(_loc10_.length > 0)
         {
            oScope._oAppShell.createWordListRecords(userDBLocation,_loc10_);
         }
         oScope.dispatchEvent({type:WORDLIST_SYNC_EVENT});
      };
      var _loc13_ = this._oAppModel.getXMLPath(_s_XML_WORDLISTS,CONNECTION_ID);
      com.ccontrol.load.XMLLoader.load(_loc13_,_loc12_);
   }
   function enableTabbing(enable)
   {
      enable = enable != undefined ? enable : true;
      if(enable)
      {
         switch(this.currentScreen)
         {
            case SCREEN_LOGIN:
               this.updateTabbing(true);
               this._oLoginScreen.updateTabbing(true);
               break;
            case SCREEN_PROFILE:
               this._oProfileScreen.updateTabbing(true);
         }
      }
      else
      {
         this.updateTabbing(false);
         switch(this.currentScreen)
         {
            case SCREEN_LOGIN:
               this._oLoginScreen.updateTabbing(false);
               return;
            case SCREEN_PROFILE:
               this._oProfileScreen.updateTabbing(false);
               return;
            default:
               return;
         }
      }
   }
   function requestUpdateLicence()
   {
      this.updateTabbing(false);
      this._oDialogs.showDialog(app.bdc.nlp.screens.profile_control.Dialogs.UPDATE_LICENCE);
   }
   function licenceUpdated()
   {
      this.updateTabbing(true);
      this._oDialogs.showDialog();
   }
   function requestCreateGroup()
   {
      this.updateTabbing(false);
      this._oDialogs.showDialog(app.bdc.nlp.screens.profile_control.Dialogs.CREATE_GROUP);
   }
   function requestDeleteGroup()
   {
      this.updateTabbing(false);
      this._oDialogs.showDialog(app.bdc.nlp.screens.profile_control.Dialogs.DELETE_GROUP);
   }
   function requestDeleteProfile()
   {
      this.updateTabbing(false);
      this._oDialogs.showDialog(app.bdc.nlp.screens.profile_control.Dialogs.DELETE_PROFILE);
   }
   function requestEditGroup(groupId, groupName)
   {
      this.currentGroupIdToEdit = groupId;
      this.currentGroupNameToEdit = groupName;
      this.updateTabbing(false);
      this._oDialogs.showDialog(app.bdc.nlp.screens.profile_control.Dialogs.EDIT_GROUP);
   }
   function requestCopyAllRecords()
   {
      this.updateTabbing(false);
      this._oDialogs.showDialog(app.bdc.nlp.screens.profile_control.Dialogs.COPY_ALL_RECORDS);
   }
   function allRecordsCopied()
   {
      this.updateTabbing(true);
      this._oDialogs.showDialog();
   }
   function requestCopyRecord(profileLoc)
   {
      this.profileLocation = profileLoc;
      this.updateTabbing(false);
      this._oDialogs.showDialog(app.bdc.nlp.screens.profile_control.Dialogs.COPY_RECORD);
   }
   function recordCopied()
   {
      this.updateTabbing(true);
      this._oDialogs.showDialog();
   }
   function requestSetupSharing()
   {
      this.updateTabbing(false);
      this._oDialogs.showDialog(app.bdc.nlp.screens.profile_control.Dialogs.SETUP_SHARING);
   }
   function sharingSetup(changed)
   {
      this.updateTabbing(true);
      this._oDialogs.showDialog();
      if(changed)
      {
         this.openScreen(SCREEN_LOGIN);
      }
   }
   function groupCreated(groupName, groupId)
   {
      this.updateTabbing(true);
      this._oDialogs.showDialog();
      this._oGroupManagement.groupCreated(groupName,groupId);
   }
   function groupNameEdited(groupName, groupId)
   {
      this.updateTabbing(true);
      this._oDialogs.showDialog();
      this.currentGroupIdToEdit = null;
      this.currentGroupNameToEdit = null;
      this._oGroupManagement.groupNameEdited(groupName,groupId);
   }
   function onConfirmationSelected(state)
   {
      this.updateTabbing(true);
      this._oDialogs.showDialog();
      this.dispatchEvent({type:EVENT_CONFIRMATION,state:state});
   }
   function requestUserRole()
   {
      this.updateTabbing(false);
      this._oDialogs.showDialog(app.bdc.nlp.screens.profile_control.Dialogs.REQUEST_USER_ROLE);
   }
   function userRoleDefined(role)
   {
      this.updateTabbing(true);
      this._oDialogs.showDialog();
      this._oProfileScreen.userRoleDefined(role);
   }
   function addEventListener()
   {
   }
   function removeEventListener()
   {
   }
   function dispatchEvent()
   {
   }
   function configure(configureObj)
   {
      this.currentGroupIdToEdit = null;
      this.adminLoggedIn = false;
      this._bInitiated = false;
      mx.events.EventDispatcher.initialize(this);
      this.buildUserArea();
      if(!app.bdc.nlp.NLP.CONFIGURED)
      {
         app.bdc.nlp.NLP.CONFIGURED = true;
         this._oAppModel.checkFileAccess(mx.utils.Delegate.create(this,this.continueConfigure));
      }
      else
      {
         this.continueConfigure();
      }
   }
   function continueConfigure()
   {
      this.$createRecentUsersSO();
      PROFILE_SYNC = new app.bdc.nlp.screens.profile_control.ProfileSync(this,this._oAppModel,this._oAppShell);
      var _loc2_ = {};
      _loc2_.appModel = this._oAppModel;
      _loc2_.appShell = this._oAppShell;
      if(this._oAppModel.getProgramVersionType(CONNECTION_ID) == this._oAppModel.getNetworkVersionName(CONNECTION_ID))
      {
         _loc2_.multiuser = true;
      }
      else
      {
         _loc2_.multiuser = false;
      }
      this._oAdmin = new app.bdc.nlp.screens.profile_control.Admin(this.admin_mc,this,_loc2_);
      this._oDialogs = new app.bdc.nlp.screens.profile_control.Dialogs(this.dialogs_mc,this,_loc2_);
      this._oAdmin.loggedIn = false;
      this.$applyListeners();
      if(this._oAppModel.getEditingProfile(CONNECTION_ID))
      {
         this.openScreen(SCREEN_PROFILE);
      }
      else
      {
         this.openScreen(SCREEN_LOGIN);
      }
      this.updateTabbing(true);
      this._bInitiated = true;
      this.$configured();
   }
   function buildUserArea()
   {
      this.$ensureConfigDatabase();
      this.$ensureRecordingStudioDatabase();
      this.$ensureUsersDatabase();
      this.$ensureProfileTemplateDatabase();
      this.$setConfigData();
      this._oAppModel.displayUserLicence();
   }
   function activate()
   {
      this.$justPlay();
   }
   function destroy()
   {
      this._oDialogs.destroy();
      this._oAdmin.destroy();
      this._oLoginScreen.destroy();
      this._oProfileScreen.destroy();
      this._oSearchScreen.destroy();
      this._oGroupManagement.destroy();
      this._oDialogs = null;
      this._oAdmin = null;
      this._oLoginScreen = null;
      this._oProfileScreen = null;
      this._oSearchScreen = null;
      this._oGroupManagement = null;
      this.enableTabbing(false);
   }
   function keysEnabled(enabled)
   {
      this.enableTabbing(enabled);
   }
   function trace(message)
   {
      this.$trace(message);
   }
   function showMessage(message)
   {
      this._oAppModel.showMessage(message);
   }
   function buttonMessage(message)
   {
      this.$buttonMessage(message);
   }
   function hideButtonMessage()
   {
      this.$hideButtonMessage();
   }
   function error(className, functionName, userMessage, techMessage)
   {
      this.$error(className,functionName,userMessage,techMessage);
   }
   function openScreen(screen)
   {
      this.currentScreenClass.destroy();
      this.currentScreenClass = null;
      this.gotoAndStop(screen);
      this.$showAdmin();
      this.$showCommonElements();
      this.showBackToLoginButton();
      var _loc2_ = {};
      _loc2_.appModel = this._oAppModel;
      _loc2_.appShell = this._oAppShell;
      switch(screen)
      {
         case SCREEN_LOGIN:
            _loc2_.initiated = this._bInitiated;
            this._oLoginScreen = new app.bdc.nlp.screens.profile_control.Login(this.login_mc,this,_loc2_);
            this.currentScreenClass = this._oLoginScreen;
            this.currentScreen = SCREEN_LOGIN;
            return;
         case SCREEN_PROFILE:
            this.updateTabbing(false);
            this._oProfileScreen = new app.bdc.nlp.screens.profile_control.Profile(this.profile_mc,this,_loc2_);
            this.currentScreenClass = this._oProfileScreen;
            this.currentScreen = SCREEN_PROFILE;
            this.$showAdmin(false);
            this.$showCommonElements(false);
            return;
         case SCREEN_SEARCH:
            this._oSearchScreen = new app.bdc.nlp.screens.profile_control.Search(this.search_mc,this,_loc2_);
            this.currentScreenClass = this._oSearchScreen;
            this.currentScreen = SCREEN_SEARCH;
            return;
         case SCREEN_GROUP_MANAGEMENT:
            this._oGroupManagement = new app.bdc.nlp.screens.profile_control.GroupManagement(this.groupManagement_mc,this,_loc2_);
            this.currentScreenClass = this._oGroupManagement;
            this.currentScreen = SCREEN_GROUP_MANAGEMENT;
            return;
         default:
            return;
      }
   }
   function openIntroVideo(mediaScreenFeatureRedirect)
   {
      this.enableTabbing(false);
      if(mediaScreenFeatureRedirect != undefined)
      {
         this._oAppModel.setMediaScreenFeatureRedirect(mediaScreenFeatureRedirect,CONNECTION_ID);
      }
      this.$getResource("videos","intro film");
   }
   function getHomeScreenVersion()
   {
      return _s_FEATURE_HOME_ISLANDS;
   }
   function $ensureConfigDatabase()
   {
      var _loc2_ = false;
      var _loc3_ = false;
      if(!this._oAppShell.isConfigDataPresent())
      {
         if(this._oAppShell.isConfigDataTemplatePresent())
         {
            _loc3_ = true;
         }
         else if(this._oAppShell.createConfigDataTemplate())
         {
            _loc3_ = true;
         }
         else
         {
            _loc2_ = true;
            this.$error(_s_CLASS_NAME,"$ensureConfigDatabase","Sorry, the programme cannot create configuration database file.","Unable to copy the template config database file from the default save area to the custom save area.");
         }
      }
      if(_loc3_)
      {
         if(!this._oAppShell.createConfigData())
         {
            _loc2_ = true;
            this.$error(_s_CLASS_NAME,"$ensureConfigDatabase","Sorry, the programme cannot create configuration database file.","Unable to copy the config database file from the template in the save area.");
         }
      }
      var _loc4_;
      if(!_loc2_)
      {
         _loc4_ = this._oAppShell.getConfigData();
         if(_loc4_.result.allowBackup == undefined)
         {
            this._oAppShell.createAllowBackup(this._oAppModel.getBackupDefault());
         }
      }
   }
   function $ensureRecordingStudioDatabase()
   {
      var _loc2_ = false;
      if(!this._oAppShell.isRecordingStudioDataTemplatePresent())
      {
         if(!this._oAppShell.createRecordingStudioDataTemplate())
         {
            this.$error(_s_CLASS_NAME,"$ensureRecordingStudioDatabase","Sorry, the programme cannot create recording studio database file.","Unable to copy the template recording studio database file from the default save area to the custom save area.");
         }
      }
   }
   function $ensureUsersDatabase()
   {
      var _loc2_ = false;
      if(!this._oAppShell.isUsersDataPresent())
      {
         if(this._oAppShell.isUsersDataTemplatePresent())
         {
            _loc2_ = true;
         }
         else if(this._oAppShell.createUsersDataTemplate())
         {
            _loc2_ = true;
         }
         else
         {
            this.$error(_s_CLASS_NAME,"Login","Sorry, the programme cannot create configuration data.","Unable to copy the template users database file from the default save area to the custom save area.");
         }
      }
      if(_loc2_)
      {
         if(!this._oAppShell.createUsersData())
         {
            this.$error(_s_CLASS_NAME,"Login","Sorry, the programme cannot create configuration data.","Unable to copy the users database file from the template in the save area.");
         }
      }
   }
   function $ensureProfileTemplateDatabase()
   {
      if(!this._oAppShell.createProfileDataTemplate())
      {
         this.$error(_s_CLASS_NAME,"Login","Sorry, the programme cannot create the profile template.","Unable to copy the template profile database file from the default save area to the custom save area.");
      }
   }
   function $setConfigData()
   {
      var _loc3_ = this._oAppShell.getConfigData();
      var _loc2_ = app.bdc.nlp.utils.NLPUtils.convertProgramVersion(_loc3_.result.programVersion);
      if(_loc2_ == null)
      {
         this._oAppModel.setProgramVersionType(this._oAppModel.getHomeVersionName(CONNECTION_ID),CONNECTION_ID);
      }
      else
      {
         this._oAppModel.setProgramVersionType(_loc2_,CONNECTION_ID);
      }
   }
   function $showCommonElements(show)
   {
      show = show != undefined ? show : true;
      this.startHere_btn._visible = show;
      this.welcomeMessage_tf._visible = show;
      this.justPlay_btn._visible = show;
   }
   function $showAdmin(show)
   {
      show = show != undefined ? show : true;
      this.admin_mc._visible = show;
   }
   function $createRecentUsersSO()
   {
      this.soRecentUsers = SharedObject.getLocal(this._oAppModel.getRecentUsersSOFilename(),"/");
   }
   function $justPlay()
   {
      var _loc3_ = "temp";
      var _loc2_ = com.ccontrol.utils.guid.GUID.create().substring(0,20);
      this._oAppShell.createProfile(_loc3_,_loc2_,this._oAppModel.getTempRoleName(CONNECTION_ID));
      this._oAppModel.setUserProfileDatabasePath(app.bdc.nlp.utils.NLPUtils.getProfileLocationByUserNameAndRole(_loc3_ + " " + _loc2_,this._oAppModel.getTempRoleName(CONNECTION_ID)),CONNECTION_ID);
      var _loc4_ = this._oAppModel.getUserProfileDatabasePath(CONNECTION_ID);
      this._fWordListSyncEvent = mx.utils.Delegate.create(this,this.$justPlayCompletion);
      this.addEventListener(WORDLIST_SYNC_EVENT,this._fWordListSyncEvent);
      this.syncWordlists(_loc4_);
   }
   function $justPlayCompletion()
   {
      this._oAppModel.setUserName("Visitor",CONNECTION_ID);
      this._oAppModel.displayUserName("",CONNECTION_ID);
      var _loc2_ = this._oAppShell.getNuggetCount(this._oAppModel.getUserProfileDatabasePath(CONNECTION_ID));
      this._oAppModel.updateNuggetCount(_loc2_.result,CONNECTION_ID);
      this._oAppShell.setQuality(this._oAppModel.getUserProfileDatabasePath(CONNECTION_ID),this._oAppModel.getQualityTestResult());
      this._oAppModel.setLoggedIn(true,CONNECTION_ID);
      this._oAppModel.openScreen(_s_FEATURE_HOME_ISLANDS,CONNECTION_ID);
   }
   function $getResource(resourceType, name, callback)
   {
      var _loc2_ = function(resource)
      {
         this._oAppModel.setMediaName(resource.name,CONNECTION_ID);
         this._oAppModel.setMediaResourceType(resource.resourceType,CONNECTION_ID);
         this._oAppModel.setMediaType(resource.mediaType,CONNECTION_ID);
         this._oAppModel.setMediaLocation(resource.location,CONNECTION_ID);
         this._oAppModel.setMediaThumbnailLocation(resource.thumbnailLocation,CONNECTION_ID);
         this._oAppModel.setMediaDescription(resource.description,CONNECTION_ID);
         this._oAppModel.setMediaFileName(resource.fileName,CONNECTION_ID);
         this._oAppModel.setMediaThumbnailFileName(resource.thumbnailFileName,CONNECTION_ID);
         this._oAppModel.setMediaInteractive(resource.interactive,CONNECTION_ID);
         this._oAppModel.openScreen(_s_FEATURE_MEDIA_SCREEN,CONNECTION_ID);
      };
      this._oAppModel.getResource(resourceType,name,mx.utils.Delegate.create(this,_loc2_),CONNECTION_ID);
   }
   function $applyListeners(apply)
   {
      var oScope = this;
      apply = apply != undefined ? apply : true;
      if(apply)
      {
         this.justPlay_btn.onRelease = function()
         {
            oScope.$justPlay();
         };
         this.justPlay_btn.onRollOver = function()
         {
            oScope.buttonMessage(_s_BUTTON_MESSAGE_JUST_PLAY);
         };
         this.justPlay_btn.onRollOut = function()
         {
            oScope.hideButtonMessage();
         };
         this.justPlay_btn.onReleaseOutside = function()
         {
            oScope.hideButtonMessage();
         };
         this.startHere_btn.onRelease = function()
         {
            oScope.openIntroVideo();
         };
         this.startHere_btn.onRollOver = function()
         {
            oScope.buttonMessage(_s_BUTTON_MESSAGE_INTRO_VIDEO);
         };
         this.startHere_btn.onRollOut = function()
         {
            oScope.hideButtonMessage();
         };
         this.startHere_btn.onReleaseOutside = function()
         {
            oScope.hideButtonMessage();
         };
         this.backToLogin_btn.onRelease = function()
         {
            oScope.openScreen(SCREEN_LOGIN);
         };
         this.backToLogin_btn.onRollOver = function()
         {
            oScope.buttonMessage(_s_BUTTON_MESSAGE_LOGIN);
         };
         this.backToLogin_btn.onRollOut = function()
         {
            oScope.hideButtonMessage();
         };
         this.backToLogin_btn.onReleaseOutside = function()
         {
            oScope.hideButtonMessage();
         };
         this.imNew_btn.onRelease = function()
         {
            oScope.openScreen(SCREEN_PROFILE);
         };
         this.imNew_btn.onRollOver = function()
         {
            oScope.buttonMessage(_s_BUTTON_MESSAGE_NEW_PROFILE);
         };
         this.imNew_btn.onRollOut = function()
         {
            oScope.hideButtonMessage();
         };
         this.imNew_btn.onReleaseOutside = function()
         {
            oScope.hideButtonMessage();
         };
      }
      else
      {
         this.justPlay_btn.onRelease = null;
         this.justPlay_btn.onRollOver = null;
         this.justPlay_btn.onRollOut = null;
         this.justPlay_btn.onReleaseOutside = null;
         this.startHere_btn.onRelease = null;
         this.startHere_btn.onRollOver = null;
         this.startHere_btn.onRollOut = null;
         this.startHere_btn.onReleaseOutside = null;
         this.backToLogin_btn.onRelease = null;
         this.backToLogin_btn.onRollOver = null;
         this.backToLogin_btn.onRollOut = null;
         this.backToLogin_btn.onReleaseOutside = null;
         this.imNew_btn.onRelease = null;
         this.imNew_btn.onRollOver = null;
         this.imNew_btn.onRollOut = null;
         this.imNew_btn.onReleaseOutside = null;
      }
   }
}
