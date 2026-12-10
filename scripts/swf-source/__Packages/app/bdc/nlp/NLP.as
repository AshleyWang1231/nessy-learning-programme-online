class app.bdc.nlp.NLP extends app.bdc.nlp.Methods
{
   var _bPDFOpen;
   var _bRestoringScreen;
   var _bScreenPresent;
   var _bSimilarScreenPresent;
   var _bViewingNuggets;
   var _oGameDataBuilder;
   var _oInterface;
   var _oRestorePointListener;
   var _oRestorer;
   var _oTabSetManager;
   var _sMediaScreenFeatureRedirect;
   var _sndGlobalSound;
   var dispatchEvent;
   var prevGameConfigData;
   static var APPLICATION;
   static var BASE_COLOR;
   static var CONFIGURED;
   static var HEIGHT;
   static var SHELL;
   static var WIDTH;
   static var _f_INITIALIZED_CALLBACK;
   static var CORE_CONNECTION_ID = "core";
   static var FEATURE_CORE = "core";
   static var READING = "reading";
   static var SPELLING = "spelling";
   static var NESSY_CHALLENGE_ONE = "one";
   static var NESSY_CHALLENGE_ALL = "all";
   var tabsetNavigation = "navigation";
   var tabsetExitDialog = "exit dialog";
   var tabsetUsefulStuff = "useful stuff";
   var tabsetProfileGeneral = "profile general";
   var tabsetProfileEntrance = "profile entrance";
   var tabsetProfileCreate = "profile create";
   var tabsetProfileDialog = "profile dialog";
   var tabsetCarouselControls = "carousel controls";
   var tabsetAnimationList = "animation list";
   var tabsetMediaControls = "media controls";
   var _aTabSets = [app.bdc.nlp.NLP.prototype.tabsetNavigation,app.bdc.nlp.NLP.prototype.tabsetExitDialog,app.bdc.nlp.NLP.prototype.tabsetProfileGeneral,app.bdc.nlp.NLP.prototype.tabsetProfileEntrance,app.bdc.nlp.NLP.prototype.tabsetProfileCreate,app.bdc.nlp.NLP.prototype.tabsetProfileDialog,app.bdc.nlp.NLP.prototype.tabsetCarouselControls,app.bdc.nlp.NLP.prototype.tabsetAnimationList,app.bdc.nlp.NLP.prototype.tabsetMediaControls,app.bdc.nlp.NLP.prototype.tabsetUsefulStuff];
   static var _s_CLASS_NAME = "app.bdc.nlp.NLP";
   static var _s_ACTIVATE_GAME = "onActivateGame";
   static var _s_DESTROY_GAME = "onDestroyGame";
   static var _s_CONFIGURE_GAME = "onConfigureGame";
   static var _s_GAME_RESULTS_SAVED = "onGameResultsSaved";
   static var _s_ENABLE_GAME = "onEnableGame";
   static var _s_DISABLE_GAME = "onDisableGame";
   function NLP(gui)
   {
      super();
      APPLICATION = this;
      this._oInterface = gui;
      this._oInterface.setAppModel(this);
   }
   function set batchResourceData(data)
   {
      var _loc4_ = "<data>";
      var _loc2_ = 0;
      while(_loc2_ < data.length)
      {
         _loc4_ += "<item>";
         for(var _loc5_ in data[_loc2_])
         {
            _loc4_ += "<prop ref=\'" + _loc5_ + "\'><![CDATA[" + data[_loc2_][_loc5_] + "]]></prop>";
         }
         _loc4_ += "</item>";
         _loc2_ = _loc2_ + 1;
      }
      _loc4_ += "</data>";
      this.setBatchResourceData(_loc4_,CORE_CONNECTION_ID);
   }
   function showPrintDialog(show)
   {
      var _loc2_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
      _loc2_.showPrintDialog(show);
   }
   function checkFileAccess(callback)
   {
      var bAllowRecordingStudio = true;
      var _loc3_;
      var mcErrorPanel;
      var _loc2_;
      var oScope = this;
      _loc3_ = new app.bdc.nlp.FileAccessTest(this);
      _loc2_ = _loc3_.testAccess(SHELL.getDefaultSaveLocation());
      if(_loc2_.error)
      {
         if(_loc2_.errorList[0].comment == app.bdc.nlp.FileAccessTest.ERROR_RECORDING_READ || _loc2_.errorList[0].comment == app.bdc.nlp.FileAccessTest.ERROR_RECORDING_WRITE || _loc2_.errorList[0].comment == app.bdc.nlp.FileAccessTest.ERROR_RECORDING_CREATE || _loc2_.errorList[0].comment == app.bdc.nlp.FileAccessTest.ERROR_RECORDING_DELETE)
         {
            bAllowRecordingStudio = false;
         }
         mcErrorPanel = this.$createPermissionsErrorPanel();
         mcErrorPanel.warning_tf.text = !bAllowRecordingStudio ? "Sorry but it seems that your user account permissions do not allow you\nto access the recording studio" : "Sorry but it seems that your user account does not have the required permissions\nto run the Nessy Learning Programme";
         mcErrorPanel.message_tf.text = _loc2_.errorList[0].comment;
         mcErrorPanel.location_tf.text = _loc2_.errorList[0].location;
         mcErrorPanel.ok_btn.onRelease = function()
         {
            oScope.$exitErrorPanel(mcErrorPanel,callback,bAllowRecordingStudio,bAllowRecordingStudio);
         };
         _f_INITIALIZED_CALLBACK();
      }
      else if(_loc2_.unfoundShareLocation != null)
      {
         this.setUnfoundShareLocation(_loc2_.unfoundShareLocation,CORE_CONNECTION_ID);
         mcErrorPanel = this.$createShareLocationErrorPanel();
         mcErrorPanel.shareLocation_tf.text = _loc2_.unfoundShareLocation;
         mcErrorPanel.defaultLocation_tf.text = SHELL.getDefaultSaveLocation();
         mcErrorPanel.ok_btn.onRelease = function()
         {
            callback();
            mcErrorPanel._visible = false;
         };
         _f_INITIALIZED_CALLBACK();
      }
      else
      {
         callback();
      }
   }
   function addTabSet(§set§, name)
   {
      var _loc4_;
      var _loc5_ = false;
      var _loc7_ = this.findTabSetIndexByName(name);
      if(_loc7_ == null)
      {
         return undefined;
      }
      this._oTabSetManager.removeSet(name);
      _loc4_ = this._oTabSetManager.getSetList();
      var _loc3_ = _loc7_ - 1;
      var _loc2_;
      while(_loc3_ >= 0)
      {
         _loc2_ = 0;
         while(_loc2_ < _loc4_.length)
         {
            if(_loc4_[_loc2_] == this._aTabSets[_loc3_])
            {
               _loc5_ = true;
               this._oTabSetManager.addSetAt(§set§,_loc2_ + 1);
               _loc2_ = _loc4_.length;
               _loc3_ = -1;
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc3_ = _loc3_ - 1;
      }
      if(!_loc5_)
      {
         this._oTabSetManager.addSetAt(§set§,0);
      }
   }
   function removeTabSet(name)
   {
      this._oTabSetManager.removeSet(name);
   }
   function findTabSetIndexByName(name)
   {
      var _loc2_ = 0;
      while(_loc2_ < this._aTabSets.length)
      {
         if(this._aTabSets[_loc2_] == name)
         {
            return _loc2_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function initialize(width, height, baseColor, qualitySetting, callBack)
   {
      CONFIGURED = false;
      this._bRestoringScreen = false;
      this._bViewingNuggets = false;
      this._bScreenPresent = false;
      this._bPDFOpen = false;
      this._bSimilarScreenPresent = false;
      this._sMediaScreenFeatureRedirect = null;
      WIDTH = width;
      HEIGHT = height;
      BASE_COLOR = baseColor;
      app.bdc.nlp.data.ApplicationData.QUALITY_TEST_RESULT = qualitySetting;
      this._sndGlobalSound = new Sound();
      this._oRestorePointListener = {};
      this._oTabSetManager = new com.ccontrol.accessibility.TabSetManager();
      _f_INITIALIZED_CALLBACK = callBack;
      this.$useLatestClasses();
      this.$createShellAPI();
      SHELL.addEventListener(app.bdc.nlp.shell.ZincShellBase.RESTORED,mx.utils.Delegate.create(this,this.$appRestored));
      this._oRestorer = new com.ccontrol.managers.RestorePointManager();
      this._oGameDataBuilder = new app.bdc.nlp.data.GameDataBuilder(this);
      this.$addRestorePointListener();
      app.bdc.nlp.data.ApplicationData.initialize(mx.utils.Delegate.create(this,this.$dataInitialized));
   }
   function openUsefulStuff(callback)
   {
      var _loc2_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
      _loc2_.openUsefulStuff(callback);
   }
   function closeUsefulStuff(callback)
   {
      var _loc2_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
      _loc2_.closeUsefulStuff(callback);
   }
   function getQualityTestResult()
   {
      return app.bdc.nlp.data.ApplicationData.QUALITY_TEST_RESULT;
   }
   function setMediaScreenFeatureRedirect(feature)
   {
      if(feature != undefined && feature != null && feature != "")
      {
         this._sMediaScreenFeatureRedirect = feature;
      }
      else
      {
         this._sMediaScreenFeatureRedirect = null;
      }
   }
   function getMediaScreenFeatureRedirect()
   {
      return this._sMediaScreenFeatureRedirect;
   }
   function openGamesRSIWithWordlist(wordlistName, connectionId)
   {
      this.setGamesRSISelection("my word lists",wordlistName,CORE_CONNECTION_ID);
      this.setGamesRSIFromUsefulStuff("true",CORE_CONNECTION_ID);
      this.setOfferAllGames("false",CORE_CONNECTION_ID);
      this.openScreen("gamesRSI",CORE_CONNECTION_ID);
   }
   function displayRestorePointData(connectionId, position)
   {
      var _loc2_;
      position = position != undefined ? position : this._oRestorer.position;
      _loc2_ = this._oRestorer.getDataString(position);
      _loc2_ = app.bdc.nlp.data.ApplicationData.getFeatureNameByConnectionId(connectionId) + ":\n------------------------------\n" + _loc2_;
      System.setClipboard(_loc2_);
      this.showMessage(_loc2_);
   }
   function displayUserLicence()
   {
      var _loc4_;
      var _loc2_ = SHELL.getConfigData();
      var _loc3_;
      var _loc5_;
      if(_loc2_.error)
      {
         this.reportError(CORE_CONNECTION_ID,"displayUserLicence","","Failed to retrieve the data from the config database.");
      }
      else
      {
         _loc5_ = app.bdc.nlp.utils.NLPUtils.getLicenceCode(_loc2_.result.licenceSize,_loc2_.result.licenceSize).code;
         if(_loc5_ == null)
         {
            _loc3_ = app.bdc.nlp.data.ApplicationData.LICENCES[0].licenceSize;
         }
         else
         {
            _loc3_ = app.bdc.nlp.utils.NLPUtils.getLicenceSize(_loc2_.result.licenceSize);
         }
         _loc4_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
         _loc4_.setUserLicense(_loc3_);
      }
   }
   function enableAllFeatures(enable, connectionId)
   {
      var _loc3_ = this._oInterface.getPresentFeatures();
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         this.enableFeature(_loc3_[_loc2_],enable);
         _loc2_ = _loc2_ + 1;
      }
   }
   function enableFeature(featureName, enable, connectionId)
   {
      connectionId = app.bdc.nlp.data.ApplicationData.getConnectionIdByFeatureName(featureName);
      if(this.isGame(featureName))
      {
         if(enable)
         {
            this.dispatchEvent({type:_s_ENABLE_GAME,connectionId:connectionId});
         }
         else
         {
            this.dispatchEvent({type:_s_DISABLE_GAME,connectionId:connectionId});
         }
      }
      else
      {
         this._oInterface.getFeatureClassByFeatureName(featureName).featureEnabled = enable;
      }
   }
   function enableCurrFeature(enable, connectionId)
   {
      var _loc2_ = this._oRestorer.getValue("featureName");
      this.enableFeature(_loc2_,enable,connectionId);
   }
   function currFeature(connectionId)
   {
      return this._oRestorer.getValue("featureName");
   }
   function featureConfigured(connectionId)
   {
      var _loc4_ = app.bdc.nlp.data.ApplicationData.getFeatureNameByConnectionId(connectionId);
      var _loc5_ = this._oInterface.getFeatureClassByFeatureName(_loc4_);
      var _loc3_ = [];
      if(_loc4_ == app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU)
      {
         this.setDefaultButtonMessage();
         this._oInterface.openScreen(app.bdc.nlp.data.ApplicationData.FEATURE_PROFILE_CONTROL,mx.utils.Delegate.create(this,this.onScreenLoaded),false);
         return undefined;
      }
      if(this.isGame(_loc4_))
      {
         _loc3_ = [app.bdc.nlp.data.ApplicationData.FEATURE_GAMES_RSI];
      }
      var _loc2_;
      switch(_loc4_)
      {
         case app.bdc.nlp.data.ApplicationData.FEATURE_PROFILE_CONTROL:
         case app.bdc.nlp.data.ApplicationData.FEATURE_HOME:
         case app.bdc.nlp.data.ApplicationData.FEATURE_RECORDS_TEACHER:
         case app.bdc.nlp.data.ApplicationData.FEATURE_RECORDS_STUDENT:
            break;
         case app.bdc.nlp.data.ApplicationData.FEATURE_NUGGET_CAVE:
            _loc3_ = [app.bdc.nlp.data.ApplicationData.FEATURE_GAMES_RSI];
            break;
         case app.bdc.nlp.data.ApplicationData.FEATURE_GAME_REPORT:
            _loc3_ = [app.bdc.nlp.data.ApplicationData.FEATURE_GAMES_RSI,app.bdc.nlp.data.ApplicationData.FEATURE_NUGGET_CAVE];
            break;
         case app.bdc.nlp.data.ApplicationData.FEATURE_MEDIA_SCREEN:
            _loc2_ = 0;
            while(_loc2_ < this._oInterface.screens.length - 1)
            {
               _loc3_.push(this._oInterface.screens[_loc2_].name);
               _loc2_ = _loc2_ + 1;
            }
            if(this.getMediaName(CORE_CONNECTION_ID) == "intro film")
            {
               this._oInterface.getFeatureClassByFeatureName("mediaScreen").videoTo100();
            }
            break;
         case app.bdc.nlp.data.ApplicationData.FEATURE_IMAGE_FLOW_RSI:
         case app.bdc.nlp.data.ApplicationData.FEATURE_ANIMATION_LIST_RSI:
      }
      if(this._bScreenPresent)
      {
         this._bScreenPresent = false;
         this._oInterface.showScreen(_loc4_,_loc3_,true);
         _loc5_.featureEnabled = true;
      }
      else
      {
         this._oInterface.showScreen(_loc4_,_loc3_,false);
         if(this.isGame(_loc4_))
         {
            flash.external.ExternalInterface.call("nlpProbeGameStarted",connectionId,this.getCurrentWordList(CORE_CONNECTION_ID));
            this.dispatchEvent({type:_s_ACTIVATE_GAME,connectionId:connectionId});
         }
         else
         {
            _loc5_.activate_base();
         }
      }
      if(app.bdc.nlp.data.ApplicationData.LOGGED_IN)
      {
         this.resetNavigation(CORE_CONNECTION_ID);
      }
      if(!app.bdc.nlp.data.ApplicationData.INITIALIZED)
      {
         _loc5_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
         _loc5_.activate_base();
         this.$guiInitialized();
      }
      this._oInterface.showDisableScreen(false);
      if(_loc4_ == app.bdc.nlp.data.ApplicationData.FEATURE_HOME && app.bdc.nlp.data.ApplicationData.LOGGED_IN)
      {
         flash.external.ExternalInterface.call("nlpProbeHomeReady");
      }
   }
   function isScreenPresent(feature)
   {
      return this._oInterface.isScreenPresent(feature);
   }
   function openScreen(featureName, connectionId)
   {
      if(featureName == app.bdc.nlp.data.ApplicationData.FEATURE_HOME && app.bdc.nlp.data.ApplicationData.LOGGED_IN && !this._bCourseStarted)
      {
         var courseStage = flash.external.ExternalInterface.call("nlpGetCourseStage");
         this._bCourseStarted = true;
         if(courseStage && this.$launchProbe(courseStage)) return;
      }
      var _loc9_;
      this.enableAllFeatures(false,CORE_CONNECTION_ID);
      if(SHELL.pdfOpen())
      {
         this.closePDF();
      }
      if(featureName != app.bdc.nlp.data.ApplicationData.FEATURE_MEDIA_SCREEN)
      {
         this.setMediaScreenFeatureRedirect(null);
      }
      if(featureName == app.bdc.nlp.data.ApplicationData.FEATURE_PROFILE_CONTROL)
      {
         if(app.bdc.nlp.data.ApplicationData.LOGGED_IN)
         {
            this.setLoggedIn(false,CORE_CONNECTION_ID);
         }
         app.bdc.nlp.data.ApplicationData.LOGGED_IN = false;
         this.setGamesRSISelection("","",CORE_CONNECTION_ID);
      }
      if(featureName == app.bdc.nlp.data.ApplicationData.FEATURE_NUGGET_CAVE)
      {
         if(app.bdc.nlp.data.ApplicationData.getFeatureNameByConnectionId(connectionId) == app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU)
         {
            this._bViewingNuggets = true;
         }
      }
      if(featureName != app.bdc.nlp.data.ApplicationData.FEATURE_NUGGET_CAVE && featureName != app.bdc.nlp.data.ApplicationData.FEATURE_GAME_REPORT)
      {
         this.setAllowCertificate(false,CORE_CONNECTION_ID);
      }
      if(app.bdc.nlp.data.ApplicationData.LOGGED_IN)
      {
         _loc9_ = SHELL.getNuggetCount(this.getUserProfileDatabasePath(CORE_CONNECTION_ID));
         this.updateNuggetCount(_loc9_.result,CORE_CONNECTION_ID);
      }
      var _loc12_;
      var _loc7_;
      var _loc5_;
      var _loc6_;
      var _loc11_;
      var _loc13_;
      var _loc3_;
      var _loc4_;
      var _loc8_;
      var _loc10_;
      if(this._oInterface.isScreenPresent(featureName))
      {
         if(this._bRestoringScreen)
         {
            this._bScreenPresent = true;
            this.onScreenLoaded(featureName,CORE_CONNECTION_ID);
            if(featureName == app.bdc.nlp.data.ApplicationData.FEATURE_HOME && this.getHomeScreenState(CORE_CONNECTION_ID) == "hills")
            {
               this.openUsefulStuff();
            }
            return undefined;
         }
         if(featureName == app.bdc.nlp.data.ApplicationData.FEATURE_HOME)
         {
            _loc12_ = this.getHomeScreenState(CORE_CONNECTION_ID);
         }
         if(featureName == app.bdc.nlp.data.ApplicationData.FEATURE_MEDIA_SCREEN)
         {
            _loc7_ = this.getMediaName(CORE_CONNECTION_ID);
            _loc5_ = this.getMediaResourceType(CORE_CONNECTION_ID);
            _loc6_ = this.getMediaType(CORE_CONNECTION_ID);
            _loc11_ = this.getMediaLocation(CORE_CONNECTION_ID);
            _loc13_ = this.getMediaThumbnailLocation(CORE_CONNECTION_ID);
            _loc3_ = this.getMediaDescription(CORE_CONNECTION_ID);
            _loc4_ = this.getMediaFileName(CORE_CONNECTION_ID);
            _loc8_ = this.getMediaThumbnailFileName(CORE_CONNECTION_ID);
            _loc10_ = this.getMediaInteractive(CORE_CONNECTION_ID);
         }
         this._bSimilarScreenPresent = true;
         this._oInterface.closeAllScreens();
         this.previousScreen(CORE_CONNECTION_ID);
         if(featureName == app.bdc.nlp.data.ApplicationData.FEATURE_HOME)
         {
            this.setHomeScreenState(_loc12_,CORE_CONNECTION_ID);
         }
         if(featureName == app.bdc.nlp.data.ApplicationData.FEATURE_MEDIA_SCREEN)
         {
            this.setMediaName(_loc7_,CORE_CONNECTION_ID);
            this.setMediaResourceType(_loc5_,CORE_CONNECTION_ID);
            this.setMediaType(_loc6_,CORE_CONNECTION_ID);
            this.setMediaLocation(_loc11_,CORE_CONNECTION_ID);
            this.setMediaThumbnailLocation(_loc13_,CORE_CONNECTION_ID);
            this.setMediaDescription(_loc3_,CORE_CONNECTION_ID);
            this.setMediaFileName(_loc4_,CORE_CONNECTION_ID);
            this.setMediaThumbnailFileName(_loc8_,CORE_CONNECTION_ID);
            this.setMediaInteractive(_loc10_,CORE_CONNECTION_ID);
         }
         this._bSimilarScreenPresent = false;
      }
      this._oInterface.openScreen(featureName,mx.utils.Delegate.create(this,this.onScreenLoaded),true);
   }
   function buttonMessage(message, connectionId)
   {
      var _loc2_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
      _loc2_.showHint(message);
   }
   function hideButtonMessage(connectionId)
   {
      var _loc2_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
      this.setDefaultButtonMessage();
   }
   function setDefaultButtonMessage(connectionId)
   {
      var _loc2_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
      if(this.getLoggedIn())
      {
         _loc2_.showHint(app.bdc.nlp.data.ApplicationData.DEFAULT_LOGGED_IN_HINTS_TEXT);
      }
      else
      {
         _loc2_.showHint(app.bdc.nlp.data.ApplicationData.DEFAULT_LOGGED_OUT_HINTS_TEXT);
      }
   }
   function getGameSettings(connectionId)
   {
      var _loc2_ = SHELL.getGameSettings(this.getUserProfileDatabasePath(CORE_CONNECTION_ID));
      if(_loc2_.error)
      {
         this.reportError(CORE_CONNECTION_ID,"getGameSettings","Sorry, previous game settings failed to load.","Failed to retrieve the game settings data.");
         return null;
      }
      return _loc2_;
   }
   function setGameSettings(gameSettings, connectionId)
   {
      var _loc2_ = SHELL.setGameSettings(this.getUserProfileDatabasePath(CORE_CONNECTION_ID),gameSettings);
      if(_loc2_.error)
      {
         this.reportError(CORE_CONNECTION_ID,"setGameSettings","Sorry, failed to save your settings.","Failed to save the game settings data.");
      }
   }
   function setLoggedIn(loggedIn, connectionId)
   {
      var _loc3_;
      if(loggedIn)
      {
         _loc3_ = this.getGameSettings(CORE_CONNECTION_ID);
         _quality = _loc3_.result.quality != "low" ? "high" : "medium";
      }
      else
      {
         _quality = "high";
      }
      if(!loggedIn && !this.getEditingProfile(CORE_CONNECTION_ID))
      {
         _loc3_ = SHELL.getUserProfileBasics(this.getUserProfileDatabasePath(CORE_CONNECTION_ID));
         if(_loc3_.result.role == "temp")
         {
            SHELL.deleteProfile(_loc3_.result.firstName + " " + _loc3_.result.surname,"temp");
         }
         this.setUserProfileDatabasePath("");
         this.setUserName("");
      }
      this.setDefaultButtonMessage();
      super.setLoggedIn(loggedIn,connectionId);
   }
   function setUserName(name, connectionId)
   {
      super.setUserName(name,connectionId);
   }
   function displayUserName(name, connectionId)
   {
      this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU).updateUserName(name);
   }
   function featureDestroyed(connectionId)
   {
   }
   function isPreviousScreen(connectionId)
   {
      return this._oRestorer.isPrevious;
   }
   function isNextScreen(connectionId)
   {
      return this._oRestorer.isNext;
   }
   function previousScreen(connectionId, steps)
   {
      var _loc2_;
      if(this.currFeature(CORE_CONNECTION_ID) == app.bdc.nlp.data.ApplicationData.FEATURE_HOME)
      {
         _loc2_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_HOME);
         if(_loc2_.allowMoveToHills)
         {
            _loc2_.moveToHills();
         }
         else
         {
            this._oRestorer.previous(steps);
         }
      }
      else
      {
         this._oRestorer.previous(steps);
      }
   }
   function nextScreen(connectionId, steps)
   {
      this._oRestorer.next(steps);
   }
   function gameActivated(connectionId)
   {
   }
   function gameResults(results, connectionId)
   {
      this._oRestorer.setValue("gameSinglePlayer",!results.singlePlayer ? "false" : "true");
      if(!results.singlePlayer)
      {
         _global.setTimeout(this,"$gameResultsSaved",1000,connectionId);
         return undefined;
      }
      var _loc9_;
      var _loc4_ = results.incorrectWords;
      var _loc6_ = [];
      var _loc17_ = true;
      var _loc23_ = this.getDoubleNuggets(CORE_CONNECTION_ID) != "true" ? false : true;
      var _loc12_ = 0;
      var _loc13_ = 0;
      var _loc3_;
      var _loc19_;
      var _loc16_;
      var _loc18_;
      var _loc21_;
      var _loc10_;
      var _loc26_;
      var _loc30_;
      var _loc31_;
      var _loc24_;
      var _loc25_;
      var _loc32_;
      var _loc20_;
      var _loc22_;
      var _loc27_;
      var _loc28_;
      var _loc11_ = "";
      var _loc15_;
      var _loc14_ = app.bdc.nlp.data.ApplicationData.getFeatureNameByConnectionId(connectionId);
      var _loc7_ = "";
      var _loc5_;
      if(_loc14_ == app.bdc.nlp.data.ApplicationData.FEATURE_NESSY_CHALLENGE)
      {
         if(this.getNessyChallengeType(CORE_CONNECTION_ID) == "one")
         {
            _loc10_ = 5;
         }
         else
         {
            _loc10_ = 5;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            if(_loc4_[_loc3_].info.readingOrSpelling == "reading")
            {
               if(_loc12_ < _loc10_)
               {
                  if(this.getNessyChallengeType(CORE_CONNECTION_ID) == "all")
                  {
                     _loc5_ = "$" + app.bdc.nlp.utils.NLPUtils.getOverallLessonNumber(_loc4_[_loc3_].info.island,_loc4_[_loc3_].info.lesson);
                  }
                  else
                  {
                     _loc5_ = "";
                  }
                  _loc6_.push("r" + _loc4_[_loc3_].word + _loc5_);
                  _loc12_ += 1;
               }
            }
            else if(_loc13_ < _loc10_)
            {
               if(this.getNessyChallengeType(CORE_CONNECTION_ID) == "all")
               {
                  _loc5_ = "$" + app.bdc.nlp.utils.NLPUtils.getOverallLessonNumber(_loc4_[_loc3_].info.island,_loc4_[_loc3_].info.lesson);
               }
               else
               {
                  _loc5_ = "";
               }
               _loc6_.push("s" + _loc4_[_loc3_].word + _loc5_);
               _loc13_ += 1;
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc6_.length)
         {
            _loc7_ += _loc6_[_loc3_];
            if(_loc3_ < _loc6_.length - 1)
            {
               _loc7_ += "|";
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      else
      {
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc7_ += _loc4_[_loc3_].word;
            if(_loc3_ < _loc4_.length - 1)
            {
               _loc7_ += "|";
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      if(_loc14_ == app.bdc.nlp.data.ApplicationData.FEATURE_NESSY_CHALLENGE)
      {
         _loc17_ = false;
         if(this.getNessyChallengeType(CORE_CONNECTION_ID) == "one")
         {
            if(results.customObj.passedIsland)
            {
               this.setNessyChallengeOneIslandPassed("true",CORE_CONNECTION_ID);
               _loc28_ = SHELL.getCompletedLessonDates(this.getUserProfileDatabasePath(CORE_CONNECTION_ID),this.getCurrentIsland() + 1);
               if(_loc28_.result.reading[9].date == null)
               {
                  _loc27_ = SHELL.getSecretLetters(this.getUserProfileDatabasePath(CORE_CONNECTION_ID));
                  _loc9_ = _loc27_.result.split("|");
                  _loc9_[this.getCurrentIsland()] = "1";
                  _loc3_ = 0;
                  while(_loc3_ < _loc9_.length)
                  {
                     _loc11_ += _loc9_[_loc3_];
                     if(_loc3_ < _loc9_.length - 1)
                     {
                        _loc11_ += "|";
                     }
                     _loc3_ = _loc3_ + 1;
                  }
                  SHELL.setSecretLetters(this.getUserProfileDatabasePath(CORE_CONNECTION_ID),_loc11_);
                  SHELL.setLessonCompletion(this.getUserProfileDatabasePath(CORE_CONNECTION_ID),"reading",this.getCurrentIsland() + 1,10);
                  SHELL.setLessonCompletion(this.getUserProfileDatabasePath(CORE_CONNECTION_ID),"spelling",this.getCurrentIsland() + 1,10);
               }
            }
            else
            {
               this.setNessyChallengeOneIslandPassed("false",CORE_CONNECTION_ID);
            }
         }
         else
         {
            if(this.getCurrentGameLessonType(CORE_CONNECTION_ID) == READING)
            {
               _loc26_ = Number(this.getNessyChallengeStartReadingIsland(CORE_CONNECTION_ID));
               _loc30_ = _loc26_ * 10;
               _loc22_ = _loc30_ + results.customObj.hitsReading;
               _loc20_ = results.customObj.endIslandReading;
            }
            else
            {
               _loc24_ = Number(this.getNessyChallengeStartSpellingIsland(CORE_CONNECTION_ID));
               _loc25_ = _loc24_ * 10;
               _loc22_ = _loc25_ + results.customObj.hitsSpelling;
               _loc20_ = results.customObj.endIslandSpelling;
            }
            SHELL.setNessyChallengeIslandPositions(this.getUserProfileDatabasePath(CORE_CONNECTION_ID),_loc20_,_loc22_,this.getCurrentGameLessonType(CORE_CONNECTION_ID));
         }
         _loc19_ = results.customObj.hitsReading;
         _loc16_ = results.customObj.missesReading;
         _loc18_ = results.customObj.hitsSpelling;
         _loc21_ = results.customObj.missesSpelling;
      }
      else
      {
         _loc19_ = this.getCurrentGameLessonType(CORE_CONNECTION_ID) != READING ? null : results.hits;
         _loc16_ = this.getCurrentGameLessonType(CORE_CONNECTION_ID) != READING ? null : results.misses;
         _loc18_ = this.getCurrentGameLessonType(CORE_CONNECTION_ID) != SPELLING ? null : results.hits;
         _loc21_ = this.getCurrentGameLessonType(CORE_CONNECTION_ID) != SPELLING ? null : results.misses;
      }
      if(_loc14_ == app.bdc.nlp.data.ApplicationData.FEATURE_NESSY_CHALLENGE)
      {
         if(this.getNessyChallengeType(CORE_CONNECTION_ID) == "all")
         {
            if(results.customObj.readingOrSpelling == READING)
            {
               _loc15_ = "challenge nessy all islands reading";
            }
            else
            {
               _loc15_ = "challenge nessy all islands spelling";
            }
         }
         else
         {
            _loc15_ = this.getCurrentWordList(CORE_CONNECTION_ID);
         }
      }
      else
      {
         _loc15_ = this.getCurrentWordList(CORE_CONNECTION_ID);
      }
      var courseSave = SHELL.setRecordData(this.getUserProfileDatabasePath(CORE_CONNECTION_ID),_loc15_,_loc19_,_loc16_,_loc18_,_loc21_,_loc17_,_loc23_);
      flash.external.ExternalInterface.call("nlpProbeGameResults",connectionId,results.hits,results.misses,results.singlePlayer,results.timeTaken,courseSave.error,this.getCurrentWordList(CORE_CONNECTION_ID));
      if(results.customString != "" && results.customString != null)
      {
         SHELL.setGameCustomString(this.getUserProfileDatabasePath(CORE_CONNECTION_ID),_loc14_,results.customString);
      }
      this._oRestorer.setValue("gameIncorrectWords",_loc7_);
      this._oRestorer.setValue("gameHits",String(results.hits));
      this._oRestorer.setValue("gameMisses",String(results.misses));
      this._oRestorer.setValue("gameTimeTaken",results.timeTaken != null ? results.timeTaken : "");
      this.setGameName(_loc14_,CORE_CONNECTION_ID);
      this.setGameDate(app.bdc.nlp.utils.NLPUtils.getDate(),CORE_CONNECTION_ID);
      _global.setTimeout(this,"$gameResultsSaved",1000,connectionId);
   }
   function gameEnded(connectionId)
   {
      var _loc2_;
      var _loc3_ = this._oRestorer.getValue("gameSinglePlayer") != "false" ? true : false;
      if(this.getGameName(CORE_CONNECTION_ID) == app.bdc.nlp.data.ApplicationData.FEATURE_NESSY_CHALLENGE)
      {
         if(this.getNessyChallengeType(CORE_CONNECTION_ID) == NESSY_CHALLENGE_ONE)
         {
            if(this.getNessyChallengeOneIslandPassed(CORE_CONNECTION_ID) == "true")
            {
               _loc2_ = true;
            }
            else
            {
               _loc2_ = false;
            }
         }
         else
         {
            _loc2_ = false;
         }
      }
      else
      {
         if(!_loc3_)
         {
            this.previousScreen(CORE_CONNECTION_ID);
            return undefined;
         }
         _loc2_ = true;
      }
      if(_loc2_)
      {
         this.setAllowCertificate(true,CORE_CONNECTION_ID);
         this.openScreen(app.bdc.nlp.data.ApplicationData.FEATURE_NUGGET_CAVE,CORE_CONNECTION_ID);
      }
      else
      {
         this.openScreen(app.bdc.nlp.data.ApplicationData.FEATURE_GAME_REPORT,CORE_CONNECTION_ID);
      }
   }
   function destroyGame(featureName, connectionId)
   {
      var _loc2_ = app.bdc.nlp.data.ApplicationData.getConnectionIdByFeatureName(featureName);
      this.dispatchEvent({type:_s_DESTROY_GAME,connectionId:_loc2_});
   }
   function getConnectionIdByFeature(featureName, connectionId)
   {
      return app.bdc.nlp.data.ApplicationData.getConnectionIdByFeatureName(featureName);
   }
   function setGameConfigData(gameConfig, replay)
   {
      replay = replay != undefined ? replay : false;
      if(replay)
      {
         gameConfig = this.prevGameConfigData;
      }
      else
      {
         this.prevGameConfigData = gameConfig;
      }
      this._oGameDataBuilder.currGameConfigData = gameConfig;
   }
   function getShell(connectionId)
   {
      return SHELL;
   }
   function toggleFullscreen(connectionId)
   {
      var _loc2_ = SHELL.pdfOpen();
      if(_loc2_)
      {
         this.closePDF(true);
      }
      SHELL.setFullscreen(app.bdc.nlp.data.ApplicationData.FULLSCREEN = !app.bdc.nlp.data.ApplicationData.FULLSCREEN,app.bdc.nlp.data.ApplicationData.KEEP_ASPECT_RATIO);
      if(_loc2_)
      {
         this.restorePDF();
      }
      if(this.currFeature(CORE_CONNECTION_ID) == "mediaScreen" && this.getMediaName(CORE_CONNECTION_ID) == "intro film")
      {
         this._oInterface.getFeatureClassByFeatureName("mediaScreen").videoTo100();
      }
   }
   function loadPDF(filePath)
   {
      var _loc2_;
      if(SHELL.loadPDF(filePath))
      {
         this._bPDFOpen = true;
         _loc2_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
         _loc2_.changeDisplay("pdf");
         return true;
      }
      return false;
   }
   function closePDF(togglingFullScreen)
   {
      var _loc3_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
      togglingFullScreen = togglingFullScreen != undefined ? togglingFullScreen : false;
      this._bPDFOpen = false;
      SHELL.closePDF();
      if(!togglingFullScreen)
      {
         _loc3_.changeDisplay("standard");
      }
   }
   function restorePDF()
   {
      var _loc2_;
      if(SHELL.restorePDF())
      {
         this._bPDFOpen = true;
         _loc2_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
         _loc2_.changeDisplay("pdf");
         return true;
      }
      return false;
   }
   function exitApplication(connectionId)
   {
      var _loc3_;
      this._oInterface.closeAllScreens();
      if(super.getLoggedIn(connectionId))
      {
         _loc3_ = SHELL.getUserProfileBasics(this.getUserProfileDatabasePath(CORE_CONNECTION_ID));
         if(_loc3_.result.role == "temp")
         {
            SHELL.deleteProfile(_loc3_.result.firstName + " " + _loc3_.result.surname,"temp");
         }
      }
      SHELL.close();
   }
   function onScreenLoaded(featureName, connectionId)
   {
      var _loc6_ = app.bdc.nlp.data.ApplicationData.getConnectionIdByFeatureName(featureName);
      var _loc4_ = this._oInterface.getFeatureClassByFeatureName(featureName);
      var _loc7_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
      var _loc5_ = {};
      var _loc9_;
      this.hideButtonMessage(CORE_CONNECTION_ID);
      if(app.bdc.nlp.data.ApplicationData.LOGGED_IN)
      {
         _loc7_.showLoggedInElements(true);
      }
      else
      {
         _loc7_.showLoggedInElements(false);
      }
      var _loc3_;
      if(this.isGame(featureName))
      {
         if(!this._bRestoringScreen)
         {
            this._oRestorer.newPoint(com.ccontrol.managers.RestorePointManager.WEAK);
            this._oRestorer.setValue("featureName",featureName);
         }
         _loc9_ = SHELL.getGameCustomString(this.getUserProfileDatabasePath(CORE_CONNECTION_ID),featureName);
         _loc3_ = _loc9_.result.customData;
         if(_loc3_ == undefined || _loc3_ == null || _loc3_ == "")
         {
            _loc3_ = null;
         }
         _loc5_.customString = _loc3_;
         this._oGameDataBuilder.configureGameData(_loc5_,featureName,mx.utils.Delegate.create(this,this.$configureGame),_loc6_);
         this._bRestoringScreen = false;
      }
      else
      {
         switch(featureName)
         {
            case app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU:
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_PROFILE_CONTROL:
               this._oRestorer.clear();
               this._oRestorer.setValue("featureName",featureName);
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_HOME:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_HOME_NESSY_CHALLENGE:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_RECORDS_TEACHER:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_RECORDS_STUDENT:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_GAMES_RSI:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_GAME_REPORT:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint(com.ccontrol.managers.RestorePointManager.WEAK);
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_NESSY_FAIR:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_RECORDS_STUDENT:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_RECORDS_TEACHER:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_MEDIA_SCREEN:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint(com.ccontrol.managers.RestorePointManager.WEAK);
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_ANIMATION_LIST_RSI:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_IMAGE_FLOW_RSI:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_RECORDING_STUDIO:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_HELP:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_SETTINGS:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_ABOUT:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_NUGGET_CAVE:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
                  if(this._bViewingNuggets)
                  {
                     this.setViewingNuggets("true",CORE_CONNECTION_ID);
                  }
                  else
                  {
                     this.setViewingNuggets("false",CORE_CONNECTION_ID);
                  }
                  this._bViewingNuggets = false;
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_ISLANDS:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_TRICKY_MOUNTAIN:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
               break;
            case app.bdc.nlp.data.ApplicationData.FEATURE_WRITING_BEACH:
               if(!this._bRestoringScreen)
               {
                  this._oRestorer.newPoint();
                  this._oRestorer.setValue("featureName",featureName);
               }
         }
      }
      var _loc8_;
      if(featureName != app.bdc.nlp.data.ApplicationData.FEATURE_PROFILE_CONTROL && featureName != app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU && featureName != app.bdc.nlp.data.ApplicationData.FEATURE_MEDIA_SCREEN)
      {
         _loc8_ = SHELL.isValidUserProfile(this.getUserProfileDatabasePath(CORE_CONNECTION_ID));
         if(_loc8_ == false || app.bdc.nlp.data.ApplicationData.LOGGED_IN == false)
         {
            this.showCriticalErrorDialog(true);
            return undefined;
         }
      }
      if(this._bScreenPresent)
      {
         this.featureConfigured(_loc6_);
         if(_loc4_.enableTabbing != undefined)
         {
            _loc4_.enableTabbing(true);
         }
      }
      else
      {
         _loc4_.configure_base(_loc5_);
      }
      this._bRestoringScreen = false;
   }
   function isGame(featureName, includeFair)
   {
      var _loc3_;
      var _loc4_;
      if(featureName == null || featureName == "")
      {
         featureName = app.bdc.nlp.GUI.CURRENT_FEATURE;
      }
      _loc4_ = app.bdc.nlp.data.ApplicationData.getConnectionIdByFeatureName(featureName);
      if(_loc4_ == "74ZIJZ76" && includeFair)
      {
         _loc3_ = true;
      }
      else
      {
         _loc3_ = app.bdc.nlp.data.ApplicationData.FEATURES[this.getFeatureIndexByFeatureName(featureName)].game;
      }
      return _loc3_;
   }
   function minimise()
   {
      this._sndGlobalSound.setVolume(0);
      this.enableCurrFeature(false,CORE_CONNECTION_ID);
      SHELL.minimise();
   }
   function showCriticalErrorDialog(show)
   {
      var _loc2_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
      _loc2_.showCriticalErrorDialog(show);
      this._oInterface.disableApplication(true);
   }
   function $appRestored(eventObj)
   {
      this.enableCurrFeature(true,CORE_CONNECTION_ID);
      this._sndGlobalSound.setVolume(100);
   }
   function $createPermissionsErrorPanel()
   {
      var _loc2_ = this._oInterface.attachMovie("permissions error panel","permissionsErrorPanel_mc",this._oInterface.getNextHighestDepth());
      _loc2_._x = WIDTH / 2;
      _loc2_._y = HEIGHT / 2;
      return _loc2_;
   }
   function $createShareLocationErrorPanel()
   {
      var _loc2_ = this._oInterface.attachMovie("share location error panel","shareLocationErrorPanel_mc",this._oInterface.getNextHighestDepth());
      _loc2_._x = WIDTH / 2;
      _loc2_._y = HEIGHT / 2;
      return _loc2_;
   }
   function $exitErrorPanel(panel, callback, closeProgram, allowRecordingStudio)
   {
      allowRecordingStudio = allowRecordingStudio != undefined ? allowRecordingStudio : true;
      if(closeProgram)
      {
         SHELL.close();
      }
      if(!allowRecordingStudio)
      {
         this.setRecordingStudioOnDefault(false);
         callback();
      }
      panel._visible = false;
   }
   function resetNavigation(connectionId)
   {
      var _loc2_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
      _loc2_.resetNavigation();
   }
   function updateNuggetCount(count, connectionId)
   {
      var _loc2_ = this._oInterface.getFeatureClassByFeatureName(app.bdc.nlp.data.ApplicationData.FEATURE_MASTER_MENU);
      _loc2_.updateNuggetCount(count);
   }
   function setNuggetCount(count, connectionId)
   {
      if(this.getLoggedIn(CORE_CONNECTION_ID))
      {
         SHELL.setNuggetCount(this.getUserProfileDatabasePath(CORE_CONNECTION_ID),count);
         this.updateNuggetCount(count,CORE_CONNECTION_ID);
      }
   }
   function setNessyFairData(dbPath, nessyFairClass)
   {
      if(this.getLoggedIn(CORE_CONNECTION_ID))
      {
         SHELL.setNessyFairData(dbPath,nessyFairClass);
      }
   }
   function $configureGame(configObj, connectionId)
   {
      var _loc2_ = SHELL.getUserProfileBasics(this.getUserProfileDatabasePath(CORE_CONNECTION_ID));
      configObj.userFirstName = _loc2_.result.role != "temp" ? _loc2_.result.firstName : undefined;
      this.dispatchEvent({type:_s_CONFIGURE_GAME,configObj:configObj,connectionId:connectionId});
   }
   function $useLatestClasses()
   {
      var _loc3_ = new app.bdc.nlp.screens.ScreenBase();
      var _loc7_ = new app.bdc.nlp.screens.DummyModel();
      var _loc12_ = new app.bdc.nlp.screens.media_displayer.MediaDisplayer();
      var _loc10_ = new app.bdc.nlp.games.GameAPI();
      var _loc2_ = new app.bdc.nlp.games.Game();
      var _loc4_ = new com.ccontrol.components.list.List();
      var _loc1_ = new app.bdc.nlp.data.xml_parsers.IslandParser();
      var _loc8_ = new app.bdc.nlp.data.xml_parsers.WordListsParser();
      var _loc6_ = new com.ccontrol.utils.print.renderers.MultiplePageRenderer();
      var _loc5_ = new com.ccontrol.utils.print.renderers.BitmapDataRenderer();
      var _loc9_ = new com.ccontrol.utils.print.data.PrintablePageProperty();
      var _loc11_ = new com.ccontrol.utils.print.PrintingJob();
      false;
      false;
      false;
      false;
      false;
      false;
      false;
      false;
      false;
      false;
      false;
      false;
   }
   function $gameResultsSaved(connectionId)
   {
      this.dispatchEvent({type:_s_GAME_RESULTS_SAVED,connectionId:connectionId});
   }
   function $createShellAPI()
   {
      if(app.bdc.nlp.shell.External.doesShellExists(app.bdc.nlp.shell.External.ZINC))
      {
         SHELL = app.bdc.nlp.shell.External.getShell(app.bdc.nlp.shell.External.ZINC);
      }
      else
      {
         SHELL = app.bdc.nlp.shell.External.getShell(app.bdc.nlp.shell.External.FLASH);
      }
   }
   function $dataInitialized()
   {
      SHELL.setFullscreen(app.bdc.nlp.data.ApplicationData.FULLSCREEN,app.bdc.nlp.data.ApplicationData.KEEP_ASPECT_RATIO);
      this._oInterface.initialize();
   }
   function $launchProbe(stageId)
   {
      var brain = stageId == "106253" || stageId == "106477";
      if(!brain && stageId != "106217" && stageId != "106224" && stageId != "106231" && stageId != "106238" && stageId != "106245" && stageId != "106357" && stageId != "106369" && stageId != "106396" && stageId != "106429" && stageId != "106458" && stageId != "106464" && stageId != "106470" && stageId != "106531" && stageId != "106562") return false;
      if(!app.bdc.nlp.data.ApplicationData.LOGGED_IN) return false;
      var games = this.getGameData(CORE_CONNECTION_ID);
      var i = 0;
      while(i < games.length)
      {
         var gameName = brain ? "brainDrain" : "gorillaTickler";
         if(games[i].name == gameName)
         {
            var d = games[i].data;
            var cfg = {name:gameName,readingOrSpelling:"reading",dynamicGame:d.dynamicGame,customConfigXML:brain ? "assets/brain-course-config.xml" : d.customConfig.xml.path,customWordlists:d.customConfig.wordlists,useSounds:d.useSounds,autoLoadSounds:d.autoLoadSounds};
            this.setCurrentWordList("stage_" + stageId,CORE_CONNECTION_ID);
            this.setCurrentWordListLocation(brain ? "" : "assets/stage-wordlists/",CORE_CONNECTION_ID);
            this.setCurrentWordListPackage("stage_" + stageId,CORE_CONNECTION_ID);
            this.setCurrentSentenceListPackage(null,CORE_CONNECTION_ID);
            this.setCurrentGameLessonType("reading",CORE_CONNECTION_ID);
            this.setPlayingStandardGame("true",CORE_CONNECTION_ID);
            this.setDoubleNuggets("false",CORE_CONNECTION_ID);
            this.setGameConfigData(cfg);
            this.openScreen(gameName,CORE_CONNECTION_ID);
            return true;
         }
         i++;
      }
      return false;
   }
   function $guiInitialized()
   {
      flash.external.ExternalInterface.addCallback("nlpLaunchProbe",this,this.$launchProbe);
      app.bdc.nlp.data.ApplicationData.INITIALIZED = true;
      _f_INITIALIZED_CALLBACK();
      this._oInterface.revealApplication();
   }
   function $addRestorePointListener()
   {
      this._oRestorePointListener.anon = function(eventObj)
      {
         switch(eventObj.type)
         {
            case com.ccontrol.managers.RestorePointManager.NEW_POINT:
               return;
            case com.ccontrol.managers.RestorePointManager.NEXT:
               this.$nextScreen();
               return;
            case com.ccontrol.managers.RestorePointManager.POINT_CHANGE:
               return;
            case com.ccontrol.managers.RestorePointManager.PREVIOUS:
               this.$previousScreen();
               return;
            default:
               return;
         }
      };
      this._oRestorer.addEventListener(com.ccontrol.managers.RestorePointManager.NEW_POINT,mx.utils.Delegate.create(this,this._oRestorePointListener.anon));
      this._oRestorer.addEventListener(com.ccontrol.managers.RestorePointManager.NEXT,mx.utils.Delegate.create(this,this._oRestorePointListener.anon));
      this._oRestorer.addEventListener(com.ccontrol.managers.RestorePointManager.POINT_CHANGE,mx.utils.Delegate.create(this,this._oRestorePointListener.anon));
      this._oRestorer.addEventListener(com.ccontrol.managers.RestorePointManager.PREVIOUS,mx.utils.Delegate.create(this,this._oRestorePointListener.anon));
   }
   function $previousScreen()
   {
      if(!this._bSimilarScreenPresent)
      {
         this._bRestoringScreen = true;
         this.openScreen(this._oRestorer.getValue("featureName"),CORE_CONNECTION_ID);
      }
   }
   function $nextScreen()
   {
      this._bRestoringScreen = true;
      this.openScreen(this._oRestorer.getValue("featureName"),CORE_CONNECTION_ID);
   }
   function $pdfOpen()
   {
   }
   function $pdfClosed()
   {
   }
}
