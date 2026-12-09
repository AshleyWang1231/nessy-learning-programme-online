class app.bdc.nlp.games.gorilla_tickler.GorillaTickler extends app.bdc.nlp.games.Game implements app.bdc.nlp.games.IGame
{
   var $gameConfigured;
   var $sendResults;
   var _bKeysEnabled;
   var _bTimerEnabled;
   var _clip;
   var _fProxyGameStats;
   var _oGame;
   var _oInputData;
   var _screen;
   var dispatchEvent;
   var gameResults;
   var oSounds;
   static var _s_CONNECTION_ID = "JP7IM4NZ";
   function GorillaTickler()
   {
      super();
      this._clip = MovieClip(this);
      this._bKeysEnabled = true;
      this._fProxyGameStats = utils.Proxy.create(this,this.$gameStats);
      this.oSounds = new com.ccontrol.sound.Sounds(this._clip.soundHolder);
      this.oSounds.registerSound("instructions1");
      this.oSounds.registerSound("instructions2");
      this.oSounds.registerSound("instructions3");
      this.oSounds.registerGroup("instructions",["instructions1","instructions2","instructions3"]);
      this.oSounds.registerSound("bg_loop");
      this.oSounds.registerSound("male_laugh1");
      this.oSounds.registerSound("male_laugh2");
      this.oSounds.registerSound("male_laugh3");
      this.oSounds.registerSound("male_laugh4");
      this.oSounds.registerSound("male_laugh5");
      this.oSounds.registerSound("male_laugh6");
      this.oSounds.registerSound("male_laugh7");
      this.oSounds.registerSound("female_laugh1");
      this.oSounds.registerSound("female_laugh2");
      this.oSounds.registerSound("female_laugh3");
      this.oSounds.registerSound("female_laugh4");
      this.oSounds.registerSound("female_laugh5");
      this.oSounds.registerSound("female_laugh6");
      this.oSounds.registerSound("beat_chest");
      this.oSounds.registerSound("male_beatchest2");
      this.oSounds.registerSound("female_beatchest2");
      this.oSounds.registerGroup("male_laugh",["male_laugh1","male_laugh2","male_laugh3","male_laugh4","male_laugh5","male_laugh6","male_laugh7"]);
      this.oSounds.registerGroup("female_laugh",["female_laugh1","female_laugh2","female_laugh3","female_laugh4","female_laugh5","female_laugh6"]);
      this.oSounds.registerGroup("male_beatchest",["beat_chest"]);
      this.oSounds.registerGroup("female_beatchest",["beat_chest"]);
   }
   function getConnectionId()
   {
      return _s_CONNECTION_ID;
   }
   function configure()
   {
      this.oSounds.play("bg_loop",true);
      this.$gameConfigured();
   }
   function activate()
   {
      this._bTimerEnabled = true;
      this.fTransitionTo("intro");
      this.dispatchEvent({type:app.bdc.nlp.games.Game.ACTIVATED,connectionId:_s_CONNECTION_ID});
      Key.addListener(this);
   }
   function keysEnable(enabled)
   {
      this._bKeysEnabled = enabled;
      this._oGame.fSetKeysEnabled(enabled);
   }
   function destroy()
   {
      this.oSounds.stop("bg_loop");
      Key.removeListener(this._oGame.oBushMgr);
      this.$gameListeners(false);
      this.dispatchEvent({type:app.bdc.nlp.games.Game.DESTROYED,connectionId:_s_CONNECTION_ID});
   }
   function resultsSaved()
   {
      this.fTransitionTo("outro");
   }
   function fTransitionTo(section)
   {
      section = "" + section;
      if(section == this._screen)
      {
         return undefined;
      }
      this.fClearBtnMsg();
      switch(section)
      {
         case "start":
         case "instructions":
         case "intro":
         case "game":
         case "outro":
            this._screen = section;
            MovieClip(this).gotoAndStop(section);
            return;
         default:
            this.dispatchEvent({type:app.bdc.nlp.games.Game.TRACE_MESSAGE,message:"fTransitionTo(\'" + section + "\'): Unknown section",connectionId:_s_CONNECTION_ID});
            return;
      }
   }
   function onKeyDown()
   {
      if(!this._bKeysEnabled)
      {
         return undefined;
      }
      switch(this._screen)
      {
         case "start":
            return;
         case "instructions":
            return;
         case "intro":
            return;
         case "game":
            return;
         case "outro":
            return;
         default:
            return;
      }
   }
   function fBtnMsg(p_sMsg)
   {
      this.dispatchEvent({type:app.bdc.nlp.games.Game.BUTTON_MESSAGE,message:p_sMsg,connectionId:_s_CONNECTION_ID});
   }
   function fClearBtnMsg()
   {
      this.dispatchEvent({type:app.bdc.nlp.games.Game.HIDE_BUTTON_MESSAGE,connectionId:_s_CONNECTION_ID});
   }
   function fGameEnded()
   {
      this._clip.outroAnim.stop();
      this.dispatchEvent({type:app.bdc.nlp.games.Game.ENDED,connectionId:_s_CONNECTION_ID});
   }
   function fReadInstructions()
   {
      this.oSounds.stop("instructions");
      this.oSounds.play("instructions" + this._clip.instructionsPanel._nScreen);
   }
   function fStartScreen()
   {
      this._clip.btnStart.onRollOver = utils.Proxy.create(this,this.fBtnMsg,app.bdc.nlp.games.ButtonStrings.COMMON_START_GAME);
      this._clip.btnStart.onRollOut = this._clip.btnStart.onDragOut = utils.Proxy.create(this,this.fClearBtnMsg);
      this._clip.btnStart.onRelease = utils.Proxy.create(this,this.fBtnStartRelease);
      this._clip.btnInstructions.onRollOver = utils.Proxy.create(this,this.fBtnMsg,app.bdc.nlp.games.ButtonStrings.COMMON_VIEW_INSTRUCTIONS);
      this._clip.btnInstructions.onRollOut = this._clip.btnInstructions.onDragOut = utils.Proxy.create(this,this.fClearBtnMsg);
      this._clip.btnInstructions.onRelease = utils.Proxy.create(this,this.fTransitionTo,"instructions");
   }
   function fBtnStartRelease()
   {
      this._bTimerEnabled = this._clip.chkTimerEnabled.ticked;
      this.fTransitionTo("intro");
   }
   function fInstructionsScreen()
   {
      this._clip.btnBack.onRollOver = utils.Proxy.create(this,this.fBtnMsg,app.bdc.nlp.games.ButtonStrings.COMMON_BACK_TO_START);
      this._clip.btnBack.onRollOut = this._clip.btnBack.btnBack = utils.Proxy.create(this,this.fClearBtnMsg);
      this._clip.btnBack.onRelease = utils.Proxy.create(this,this.fTransitionTo,"start");
      this._clip.instructionsPanel.btnSpeak.onRollOver = utils.Proxy.create(this,this.fBtnMsg,app.bdc.nlp.games.ButtonStrings.COMMON_READ_INSTRUCTIONS);
      this._clip.instructionsPanel.btnSpeak.onRollOut = this._clip.instructionsPanel.btnSpeak.onDragOut = utils.Proxy.create(this,this.fClearBtnMsg);
      this._clip.instructionsPanel.btnSpeak.onRelease = utils.Proxy.create(this,this.fReadInstructions);
   }
   function fIntroScreen()
   {
      utils.Animator.fFindFrame(this._clip.introAnim,utils.Proxy.create(this,this.fTransitionTo),undefined,["game"]);
   }
   function fStartGame()
   {
      var _loc2_;
      switch(this._oInputData.textSize)
      {
         case 1:
            _loc2_ = false;
            break;
         case 2:
         default:
            _loc2_ = true;
      }
      this._oGame = new app.bdc.nlp.games.gorilla_tickler.GorillaTicklerGame(this,this._oInputData.wordList,_loc2_,this._bTimerEnabled,this._bKeysEnabled,this.gameResults);
      this.$gameListeners(true);
   }
   function fOutroScreen()
   {
      utils.Animator.fFindFrame(this._clip.outroAnim,utils.Proxy.create(this,this.fGameEnded));
   }
   function $gameListeners(p_b)
   {
      if(p_b)
      {
         this._oGame.addEventListener(app.bdc.nlp.games.gorilla_tickler.GorillaTicklerGame.EVT_GAME_STATS,this._fProxyGameStats);
      }
      else
      {
         this._oGame.removeEventListener(app.bdc.nlp.games.gorilla_tickler.GorillaTicklerGame.EVT_GAME_STATS,this._fProxyGameStats);
      }
   }
   function $gameStats(p_oEvt)
   {
      this.$sendResults();
   }
}
