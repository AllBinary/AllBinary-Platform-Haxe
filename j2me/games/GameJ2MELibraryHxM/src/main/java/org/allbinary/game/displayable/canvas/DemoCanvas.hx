/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.game.displayable.canvas;

import javax.microedition.lcdui.Command;
import javax.microedition.lcdui.CommandListener;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Item;
import org.allbinary.J2MEUtil;
import org.allbinary.animation.Animation;
import org.allbinary.animation.IndexedAnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.business.advertisement.GameAdStateFactory;
import org.allbinary.canvas.BaseGameStatistics;
import org.allbinary.canvas.CustomGameMenuUtil;
import org.allbinary.canvas.FullScreenUtil;
import org.allbinary.canvas.GameStatisticsFactory;
import org.allbinary.canvas.RunnableCanvas;
import org.allbinary.game.GameAdState;
import org.allbinary.game.GameInfo;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.configuration.event.ChangedGameFeatureListener;
import org.allbinary.game.configuration.feature.Features;
import org.allbinary.game.configuration.feature.GameFeatureFactory;
import org.allbinary.game.configuration.feature.InputFeatureFactory;
import org.allbinary.game.configuration.feature.MainFeatureFactory;
import org.allbinary.game.init.BasicBuildGameInitializerFactory;
import org.allbinary.game.init.GameInitializationUtil;
import org.allbinary.game.input.GameInputStrings;
import org.allbinary.game.input.GameKey;
import org.allbinary.game.input.GameKeyFactory;
import org.allbinary.game.input.PlatformInputMappingFactory;
import org.allbinary.game.input.event.DownGameKeyEventHandler;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.input.event.GameKeyEventFactory;
import org.allbinary.game.input.event.GameKeyEventHandler;
import org.allbinary.game.input.event.UpGameKeyEventHandler;
import org.allbinary.game.input.mapping.InputToGameKeyMapping;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.SWTUtil;
import org.allbinary.game.midlet.DemoGameMidlet;
import org.allbinary.game.score.HighScoreCommands;
import org.allbinary.game.score.HighScores;
import org.allbinary.game.score.HighScoresFactoryInterface;
import org.allbinary.game.score.HighScoresHelper;
import org.allbinary.game.score.HighScoresHelperBase;
import org.allbinary.game.score.HighScoresPaintable;
import org.allbinary.game.score.NullHighScoresSingletonFactory;
import org.allbinary.game.state.GameState;
import org.allbinary.game.state.GameStateFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.ResizableListenerHandler;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.BasicColorFactory;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.graphics.displayable.event.DisplayChangeEvent;
import org.allbinary.graphics.displayable.event.DisplayChangeEventHandler;
import org.allbinary.graphics.displayable.event.DisplayChangeEventListener;
import org.allbinary.graphics.displayable.screen.FullScreenPaintableFactory;
import org.allbinary.graphics.form.CommandCurrentSelectionFormFactory;
import org.allbinary.graphics.form.FormType;
import org.allbinary.graphics.form.FormTypeFactory;
import org.allbinary.graphics.form.ScrollSelectionForm;
import org.allbinary.graphics.form.ScrollSelectionFormNoneFactory;
import org.allbinary.graphics.form.item.CommandTextItemArrayFactory;
import org.allbinary.graphics.form.item.ABCustomItem;
import org.allbinary.graphics.opengles.CurrentDisplayableFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureFactory;
import org.allbinary.graphics.opengles.OpenGLFeatureUtil;
import org.allbinary.graphics.opengles.OpenGLThreadUtil;
import org.allbinary.graphics.paint.InitUpdatePaintable;
import org.allbinary.graphics.paint.NullPaintable;
import org.allbinary.graphics.paint.Paintable;
import org.allbinary.graphics.paint.PaintableInterface;
import org.allbinary.graphics.paint.StatePaintable;
import org.allbinary.graphics.paint.StatePaintableFactory;
import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler;
import org.allbinary.logic.communication.log.ForcedLogUtil;
import org.allbinary.logic.communication.log.PreLogUtil;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.system.os.OperatingSystemFactory;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.system.security.licensing.InApplicationPurchaseFactory;
import org.allbinary.logic.system.security.licensing.LockableFeature;
import org.allbinary.logic.system.security.licensing.LockableFeatureFactory;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.logic.util.event.EventStrings;
import org.allbinary.media.audio.AllBinaryMediaManager;
import org.allbinary.media.audio.EarlySoundsFactory;
import org.allbinary.media.audio.PrimaryPlayerQueueFactory;
import org.allbinary.media.audio.SecondaryPlayerQueueFactory;
import org.allbinary.string.CommonSeps;
import org.allbinary.thread.NullThread;
import org.allbinary.thread.ThreadFactoryUtil;
import org.allbinary.thread.ThreadUtil;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ABHashtable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

class DemoCanvas extends RunnableCanvas implements GameCanvasRunnableInterface implements MenuListener implements DisplayChangeEventListener implements DemoPaintableInterface {
    public final basicColorFactory : BasicColorFactory;
    public final myCommandsFactory : MyCommandsFactory;
    public final gameAdStateFactory : GameAdStateFactory;
    public final gameInputStrings : GameInputStrings;
    public final gameStateFactory : GameStateFactory;
    private final threadFactoryUtil : ThreadFactoryUtil;
    public final formUtil : FormUtil;
    public var fullscreenPaintable : Paintable;
    private var basicGameDemoPaintable : StatePaintable;
    private var specialAnimationInterface : SpecialAnimation;
    private var paintedSpecialAnimationInterface : Animation;
    private final fullScreenUtil : FullScreenUtil;
    private var gameCanvas : AllBinaryGameCanvas;
    private final highScoresHelper : HighScoresHelperBase;
    private final realHighScoresPaintable : HighScoresPaintable;
    private var highScoresPaintable : Paintable;
    private var state : Int;
    private var canvasThread : Thread;
    private final timeDelayHelper : TimeDelayHelper;
    private var basicColor : BasicColor;
    public final abeClientInformation : AbeClientInformationInterface;
    private final highScoresFactoryInterface : HighScoresFactoryInterface;
    private var menuInputProcessor : BasicMenuInputProcessor;
    private var menuForm : ScrollSelectionForm;
    private final gameInitializationInterfaceFactoryInterface : BasicBuildGameInitializerFactory;
    private var initialized : Bool = false;
    private final demoGameRunnable : DemoGameStartupRunnable;
    private var defaultPaintableInterface : Paintable;
    private var paintableInterface : PaintableInterface;
    private final overlayPaintable : InitUpdatePaintable;
    private final progressPaintable : PaintableInterface;
    private var tempWait : Int;
    private final inputToGameKeyMapping : InputToGameKeyMapping;
    public var gameRunnable : GameRunnable;
    public function new(abeClientInformation : AbeClientInformationInterface, commandListener : CommandListener, highScoresFactoryInterface : HighScoresFactoryInterface, paintable : Paintable, overlayPaintable : InitUpdatePaintable, gameInitializationInterfaceFactoryInterface : BasicBuildGameInitializerFactory, isContinue : Bool) {
        super(commandListener, CurrentDisplayableFactory.getInstance().DEFAULT_CHILD_NAME_LIST, true);
        this.basicColorFactory = BasicColorFactory.getInstance();
        this.myCommandsFactory = MyCommandsFactory.getInstance();
        this.gameAdStateFactory = GameAdStateFactory.getInstance();
        this.gameInputStrings = GameInputStrings.getInstance();
        this.gameStateFactory = GameStateFactory.getInstance();
        this.threadFactoryUtil = ThreadFactoryUtil.getInstance();
        this.formUtil = FormUtil.getInstance();
        this.fullscreenPaintable = FullScreenPaintableFactory.getInstance().paintable;
        this.basicGameDemoPaintable = StatePaintableFactory.getInstance();
        this.specialAnimationInterface = SpecialAnimation.getInstance();
        this.paintedSpecialAnimationInterface = SpecialAnimation.getInstance();
        this.fullScreenUtil = FullScreenUtil.getInstance();
        this.gameCanvas = NullGameCanvas.getInstance();
        this.highScoresHelper = new HighScoresHelper();
        this.realHighScoresPaintable = new HighScoresPaintable();
        this.highScoresPaintable = NullPaintable.getInstance();
        this.state = 0;
        this.canvasThread = NullThread.NULL_THREAD;
        this.timeDelayHelper = new TimeDelayHelper(6000);
        this.basicColor = this.basicColorFactory.RED;
        this.menuInputProcessor = NoMenuInputProcessor.getInstance();
        this.menuForm = ScrollSelectionForm.getNullScrollSelectionForm();
        this.defaultPaintableInterface = NullPaintable.getInstance();
        this.paintableInterface = NullPaintable.getInstance();
        this.progressPaintable = ProgressCanvasFactory.getLazyInstance();
        this.tempWait = NullWaitGameRunnable.getInstance().WAIT;
        this.inputToGameKeyMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping();
        this.gameRunnable = NullWaitGameRunnable.getInstance();
        this.isSingleKeyRepeatableProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS);
        this.NONE = GameKeyFactory.getInstance().NONE;
        this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
        this.lastKeyNotMapped = -1;
        this.baseGameStatistics = GameStatisticsFactory.getInstance();
        this.abeClientInformation = abeClientInformation;
        this.setWait(NullWaitGameRunnable.getInstance().WAIT);
        this.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface;
        GameInitializationUtil.getInstance().initDemo(abeClientInformation, this, gameInitializationInterfaceFactoryInterface);
        ResizableListenerHandler.getInstance().fireEvent(false);
        this.overlayPaintable = overlayPaintable;
        this.highScoresFactoryInterface = highScoresFactoryInterface;
        this.setDefaultPaintableInterface(paintable);
        this.setPaintableInterface(this.getDefaultPaintableInterface());
        if (isContinue) {
            this.addCommand(GameCommandsFactory.getInstance().CONTINUE_COMMAND);
        }
        if (ChangedGameFeatureListener.getInstance().isChangedFeature(GameFeatureFactory.getInstance().SOUND)) {
            this.mediaInit();
        }
        this.demoGameRunnable = new DemoGameStartupRunnable(this);
        DisplayChangeEventHandler.getInstance().addListenerInterface(this);
    }

    public function onEvent(eventObject : AllBinaryEventObject) : Void {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
    }

    public function onDisplayChangeEvent(displayChangeEvent : DisplayChangeEvent) : Void {
        try {
            this.logUtil.putF(Std.string(new StringMaker().append(this.commonLabels.START_LABEL).append(Std.string(this.displayInfo))), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT);
            final scrollSelectionForm : ScrollSelectionForm = this.getMenuForm();
            if (scrollSelectionForm != null) {
                final formType : FormType = FormTypeFactory.getInstance().getFormType();
                final rectangle : Rectangle = this.formUtil.createFormRectangle();
                scrollSelectionForm.init_Rectangle_FormType(rectangle, formType);
            }
            this.overlayPaintable.init();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
        }
    }

    public function getCustomCommands() : haxe.ds.Vector<Any> {
        final gameCommandsFactory : GameCommandsFactory = GameCommandsFactory.getInstance();
        if (J2MEUtil.isHTML()) {
            final commandArray : haxe.ds.Vector<Any> = haxe.ds.Vector.fromArrayCopy(([gameCommandsFactory.START_COMMAND, HighScoreCommands.getInstance().DISPLAY, GameInputMappingCanvas.DISPLAY, gameCommandsFactory.DISPLAY_ABOUT] : Array<Any>));
            return commandArray;
        } else {
            final commandList : BasicArrayList = new BasicArrayListD();
            commandList.add(gameCommandsFactory.START_COMMAND);
            final inApplicationPurchaseFactory : InApplicationPurchaseFactory = InApplicationPurchaseFactory.getInstance();
            if (inApplicationPurchaseFactory.isEnabled()) {
                final list : BasicArrayList = LockableFeatureFactory.getInstance().getList();
                if (list.size() > 0 && !inApplicationPurchaseFactory.isPurchased((cast list.get(0) : LockableFeature))) {
                    commandList.add(gameCommandsFactory.BUY_COMMAND);
                }
            }
            commandList.add(HighScoreCommands.getInstance().DISPLAY);
            try {
                final isOverScan : Bool = OperatingSystemFactory.getInstance().getOperatingSystemInstance().isOverScan();
                if (SWTUtil.isSWT) {
                    commandList.add(GameInputMappingCanvas.DISPLAY);
                } else if (!isOverScan) {
                    commandList.add(gameCommandsFactory.DISPLAY_OPTIONS);
                    commandList.add(gameCommandsFactory.DISPLAY_LOAD_FORM);
                    commandList.add(GameInputMappingCanvas.DISPLAY);
                }
            } catch (e : haxe.Exception) {
            }
            commandList.add(gameCommandsFactory.DISPLAY_ABOUT);
            final commandArray : haxe.ds.Vector<Any> = commandList.toArray();
            return commandArray;
        }
    }

    public override function initCommands(cmdListener : CommandListener) : Void {
        this.removeAllCommands();
        final commandArray : haxe.ds.Vector<Any> = this.getCustomCommands();
        final size : Int = commandArray.length;
        for (index in 0...size) {
            this.addCommand((cast commandArray[index] : Command));
        }
        CustomGameMenuUtil.add(this);
        this.setCommandListener(cmdListener);
    }

    // throws Exception
    public function initPostPaint() : Void {
    }

    // throws Exception
    public function mediaInit() : Void {
        AllBinaryMediaManager.init(EarlySoundsFactory.getInstance());
    }

    public function itemStateChanged(item : Item) : Void {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
    }

    // throws Exception
    public function initMenu() : Void {
        this.close();
        final commandTextItemArrayFactory : CommandTextItemArrayFactory = DemoLimitedCommandTextItemArrayFactory.getInstance().getCommandTextItemArrayFactory();
        final items : haxe.ds.Vector<ABCustomItem> = commandTextItemArrayFactory.getInstanceFor(this.getCommandStack(), this.basicColorFactory.BLACK, this.basicColorFactory.WHITE);
        final formType : FormType = FormTypeFactory.getInstance().getFormType();
        final rectangle : Rectangle = this.formUtil.createFormRectangle();
        PreLogUtil.put(Std.string(new StringMaker().append(this.commonLabels.START_LABEL).append(Std.string(this.displayInfo))), this, "initMenu");
        final scrollSelectionForm : ScrollSelectionForm = CommandCurrentSelectionFormFactory.getInstance(StringUtil.getInstance().EMPTY_STRING, items, rectangle, formType, 15, true, this.basicColorFactory.BLACK, this.basicColorFactory.WHITE);
        this.setMenuForm(scrollSelectionForm);
        final formType2 : FormType = FormTypeFactory.getInstance().getFormType();
        final rectangle2 : Rectangle = this.formUtil.createFormRectangle();
        scrollSelectionForm.init_Rectangle_FormType(rectangle2, formType2);
        if (this.getMenuForm() != ScrollSelectionFormNoneFactory.getInstance()) {
            this.setMenuInputProcessor(new CommandFormInputProcessor(new BasicArrayListD(), -1, this, this.getMenuForm()));
        }
        this.open();
    }

    public function open() : Void {
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this.getMenuInputProcessor());
        GameKeyEventHandler.getInstance().addListener(this.getMenuInputProcessor());
    }

    public function close() : Void {
        BasicMotionGesturesHandler.getInstance().removeListener(this.getMenuInputProcessor());
        GameKeyEventHandler.getInstance().removeListener(this.getMenuInputProcessor());
    }

    private static final id : Int = 0;
    public function getSourceId() : Int {
        return DemoCanvas.id;
    }

    public override function keyPressed(keyCode : Int) : Void {
        this.keyPressedByDevice(keyCode, 0);
    }

    public override function keyReleased(keyCode : Int) : Void {
        this.keyReleasedByDevice(keyCode, 0);
    }

    public override function keyRepeated(keyCode : Int) : Void {
        this.keyRepeatedByDevice(keyCode, 0);
    }

    public override function keyPressedByDevice(keyCode : Int, deviceId : Int) : Void {
        this.addGameKeyEvent(keyCode, false);
    }

    public override function keyReleasedByDevice(keyCode : Int, deviceId : Int) : Void {
        this.removeGameKeyEvent(keyCode, false);
    }

    private var isSingleKeyRepeatableProcessing : Bool;
    public override function keyRepeatedByDevice(keyCode : Int, deviceId : Int) : Void {
        if (this.isSingleKeyRepeatableProcessing) {
            this.addGameKeyEvent(keyCode, true);
        }
    }

    private final NONE : GameKey;
    private final gameKeyEventFactory : GameKeyEventFactory;
    private var lastKeyNotMapped : Int;
    private function addGameKeyEvent(keyCode : Int, repeated : Bool) : Void {
        try {
            var gameKey : GameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (gameKey != this.NONE) {
                var gameKeyEvent : GameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                DownGameKeyEventHandler.getInstance().fireEvent(gameKeyEvent);
            } else {
                if (this.lastKeyNotMapped != keyCode) {
                    this.lastKeyNotMapped = keyCode;
                    this.logUtil.putF(Std.string(new StringMaker().append(this.gameInputStrings.NO_KEY).appendint(keyCode)), this, this.gameInputStrings.ADD_KEY_EVENT);
                }
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.ADD_KEY_EVENT, e);
        }
    }

    private function removeGameKeyEvent(keyCode : Int, repeated : Bool) : Void {
        try {
            var gameKey : GameKey = this.inputToGameKeyMapping.getInstanceForCanvas(this, keyCode);
            if (gameKey != this.NONE) {
                var gameKeyEvent : GameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
                UpGameKeyEventHandler.getInstance().fireEvent(gameKeyEvent);
            } else {
                this.logUtil.putF(Std.string(new StringMaker().append(this.gameInputStrings.NO_KEY).appendint(keyCode)), this, this.gameInputStrings.REMOVE_KEY_EVENT);
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put("Key Event Error", this, this.gameInputStrings.REMOVE_KEY_EVENT, e);
        }
    }

    // synchronized
    public override function pause() : Void {
        this.close();
        this.setPaused(true);
        this.gameRunnable = NullWaitGameRunnable.getInstance();
        this.gameCanvas.pause();
    }

    // synchronized
    public override function unPause() : Void {
        this.open();
        this.gameCanvas.unPause();
        this.gameRunnable = this.gameCanvas.gameRunnable;
        this.setPaused(false);
    }

    public override function isPausable() : Bool {
        if (CurrentDisplayableFactory.getInstance().getUsedRunnable() == NullWaitGameRunnable.getInstance()) {
            return true;
        } else {
            return false;
        }
    }

    public function isGameOver() : Bool {
        this.logUtil.putF(Std.string(new StringMaker().append(this.commonStrings.NOT_IMPLEMENTED).append(" since not a game")), this, "isGameOver");
        return false;
    }

    // throws Exception
    public function setLoadStateHashtable(hashtable : ABHashtable<Any, Any>) : Void {
        this.logUtil.putF("Trying to continue a demo lol - only continue a game canvas not the demo", this, "setLoadStateHashtable");
    }

    // throws Exception
    public function getLoadStateHashtable() : ABHashtable<Any, Any> {
        this.logUtil.putF("Trying to continue a demo lol - only continue a game canvas not the demo", this, "getLoadStateHashtable");
        return this.stdUtil.NULL_TABLE;
    }

    // throws Exception
    public function getCurrentStateHashtable() : ABHashtable<Any, Any> {
        this.logUtil.putF("Trying to save the AI lol", this, "getCurrentStateHashtable");
        return this.stdUtil.NULL_TABLE;
    }

    public function setHighScoreSubmitted(isNotUsed : Bool) : Void {
    }

    public override function paint(graphics : Graphics) : Void {
        this.paintableInterface.paint(graphics);
        this.paintedSpecialAnimationInterface.paintXY(graphics, 0, 0);
        this.highScoresPaintable.paint(graphics);
        this.getBasicGameDemoPaintable().paint(graphics);
        this.overlayPaintable.paint(graphics);
        this.fullscreenPaintable.paint(graphics);
        this.progressPaintable.paint(graphics);
    }

    public function paintThreed(graphics : Graphics) : Void {
        this.paintableInterface.paintThreed(graphics);
        this.paintedSpecialAnimationInterface.paintThreedXYZ(graphics, 0, 0, 0);
    }

    // synchronized
    public function processGameOver() : Void {
        this.logUtil.putF("Not Implemented since not a game", this, "setGameOver");
    }

    public function demoStateChange() : Void {
        var newState : Int = this.state + 1;
        if (newState > 2) {
            newState = 0;
        } else if (newState == 2) {
            if (!this.highScoresHelper.isAnyHighScores()) {
                newState = 0;
            } else {
                final highScores : HighScores = this.highScoresHelper.getNextHighScores();
                if (highScores == NullHighScoresSingletonFactory.getInstance()) {
                    newState = 0;
                } else {
                    this.getRealHighScoresPaintable().setHighScores(highScores);
                }
            }
        }
        this.setState(newState);
        this.updateDemoState();
    }

    private final SET_STATE : String = "setState";
    public function updateDemoState() : Void {
        PreLogUtil.put(Std.string(SmallIntegerSingletonFactory.getInstance().createInstance(this.state)), this, this.SET_STATE);
        this.getBasicGameDemoPaintable().setState(this.state);
        if (this.state == 0) {
            this.highScoresPaintable = NullPaintable.getInstance();
            this.paintedSpecialAnimationInterface = this.getSpecialAnimationInterface();
            if (!this.demoGameRunnable.isRunning() && this.gameCanvas.isInitialized()) {
                this.getSpecialAnimationInterface().reset();
            }
        } else if (this.state == 1) {
            this.paintedSpecialAnimationInterface = SpecialAnimation.getInstance();
        } else if (this.state == 2) {
            this.highScoresPaintable = this.getRealHighScoresPaintable();
        }
        var gameAdState : GameAdState = this.gameAdStateFactory.getCurrentInstance();
        gameAdState.processPageAdState();
    }

    // throws Exception
    public function getNextRandom() : Int {
        throw new jre.lang.JavaException(this.commonStrings.NOT_IMPLEMENTED);
    }

    // throws Exception
    public function createGameLayerManager(randomValue : Int) : AllBinaryGameLayerManager {
        throw new jre.lang.JavaException(this.commonStrings.NOT_IMPLEMENTED);
    }

    // throws Exception
    public function createRunnable(randomLevel : Int) : GameCanvasRunnableInterface {
        throw new jre.lang.JavaException(this.commonStrings.NOT_IMPLEMENTED);
    }

    // throws Exception
    public function create() : Void {
        PreLogUtil.put(this.commonStrings.START, this, "create");
        this.highScoresPaintable = NullPaintable.getInstance();
        var randomLevel : Int = this.getNextRandom();
        this.gameCanvas = (cast this.createRunnable(randomLevel) : AllBinaryGameCanvas);
        this.basicColor = this.gameCanvas.getLayerManager().getForegroundBasicColor();
        this.getRealHighScoresPaintable().setBasicColorP(this.basicColor);
        this.gameCanvas.setGameCanvasStartListener(this);
        final gameInfo : GameInfo = this.gameCanvas.getLayerManager().getGameInfo();
        this.getHighScoresFactoryInterface().fetchHighScores(gameInfo, this.highScoresHelper);
    }

    // throws Exception
    public function start() : Void {
        final gameCanvas : AllBinaryGameCanvas = this.gameCanvas;
        PreLogUtil.put(Std.string(new StringMaker().append("Game Thread in DemoCanvas: ").append(this.stringUtil.toString(gameCanvas))), this, this.commonStrings.START);
        this.canvasThread = this.threadFactoryUtil.getInstanceGameCanvasRunnable(gameCanvas);
        this.gameCanvas.setThread(this.canvasThread);
        this.threadFactoryUtil.start(this.canvasThread);
        if (this.getWait() == NullWaitGameRunnable.getInstance().WAIT) {
            this.setWait(this.getTempWait());
        }
    }

    public function preDemoProcess() : Void {
        if (!this.gameCanvas.isInitialized() || this.gameCanvas.getTitle() == NullGameCanvas.NO_GAME) {
            if (AllBinaryMediaManager.update()) {
                if (!PrimaryPlayerQueueFactory.getInstance().process()) {
                    SecondaryPlayerQueueFactory.getInstance().process();
                }
            }
        }
        this.overlayPaintable.update();
    }

    // throws Exception
    public override function process() : Void {
        super.process();
        this.getMenuInputProcessor().processInputList();
        this.preDemoProcess();
        if (this.state == 0) {
            final indexedAnimationBehavior : IndexedAnimationBehavior = ((cast this.getSpecialAnimationInterface().getAnimationBehavior() : IndexedAnimationBehavior));
            if (indexedAnimationBehavior.loopIndex < 1) {
                this.timeDelayHelper.setStartTimeTNT();
            }
            var demoGameMidlet : DemoGameMidlet = (cast this.getCustomCommandListener() : DemoGameMidlet);
            if (this.gameCanvas != NullGameCanvas.getInstance() && this.gameCanvas.isGameOver()) {
                this.stopGameDemo();
                var randomLevel : Int = this.getNextRandom();
                var gameInfo : GameInfo = this.gameCanvas.getLayerManager().getGameInfo();
                gameInfo.setCurrentLevel(randomLevel);
                this.gameCanvas.setGameOver(false);
                this.start();
            } else if (this.gameCanvas == NullGameCanvas.getInstance() && demoGameMidlet.isReady()) {
                if (!this.demoGameRunnable.isRunning()) {
                    this.startDemoGame();
                    this.demoGameRunnable.setRunning(true);
                    final thread : Thread = this.threadFactoryUtil.getInstanceForRunnable(this.demoGameRunnable);
                    this.demoGameRunnable.setThread(thread);
                    this.threadFactoryUtil.start(thread);
                }
            }
        }
    }

    // throws Exception
    public function startDemoGame() : Void {
        DemoCanvasProgressUtil.showProgress(this);
    }

    // throws Exception
    public function stopGameDemo() : Void {
        if (this.gameCanvas != NullGameCanvas.getInstance()) {
            this.logUtil.putF("Set Running False", this, "stopGameDemo");
            this.gameCanvas.setRunning(false);
        }
        ThreadUtil.getInstance().join(this.canvasThread);
    }

    public function showGamePaintable() : Void {
        final METHOD_NAME : String = "showGamePaintable";
        PreLogUtil.put(this.commonStrings.START, this, METHOD_NAME);
        final isDefault : Bool = J2MEUtil.isHTML();
        if (this.gameCanvas != NullGameCanvas.getInstance() && (this.gameCanvas.isRunning() || isDefault || SWTUtil.isSWT) && !(this.gameCanvas.getType() == NullGameCanvas.TYPE)) {
            this.gameRunnable = this.gameCanvas.gameRunnable;
            PreLogUtil.put("Showing Game", this, METHOD_NAME);
            this.setPaintableInterface(this.gameCanvas);
        } else {
            this.gameRunnable = NullWaitGameRunnable.getInstance();
            PreLogUtil.put("Not Showing Game", this, METHOD_NAME);
            this.setPaintableInterface(this.getDefaultPaintableInterface());
        }
    }

    public function isReadyForStateChange() : Bool {
        return !this.demoGameRunnable.isRunning() && this.gameCanvas.isInitialized();
    }

    // throws Exception
    public function processGame() : Void {
        this.gameRunnable.run();
        if (!this.specialAnimationInterface.isComplete() && this.isReadyForStateChange()) {
            this.specialAnimationInterface.nextFrame();
        }
        if (this.timeDelayHelper.isTimeTNT() && this.isReadyForStateChange()) {
            this.demoStateChange();
        } else {
            this.process();
        }
    }

    public override function run() : Void {
        this.logUtil.putF(this.commonStrings.START_RUNNABLE, this, this.commonStrings.RUN);
        try {
            final progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
            final features : Features = Features.getInstance();
            final openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            progressCanvas.addNormalPortion(50, "Demo Thread");
            this.setCurrentThread();
            this.setRunning(true);
            if (features.isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND)) {
                progressCanvas.end();
            } else {
                progressCanvas.addNormalPortion(50, "Demo Thread Running");
            }
            this.fullScreenUtil.initOnRun(this, this.getCustomCommandListener());
            this.initMenu();
            this.initPostPaint();
            this.updateDemoState();
            if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
                while (this.gameCanvas == NullGameCanvas.getInstance() || !this.gameCanvas.isInitialized()) {
                    this.loopTimeHelper.setStartTimeTNT();
                    this.processGame();
                    this.processLoopSleep();
                }
                final demoGameRunnable : DemoGameRunnable = new DemoGameRunnable(this);
                final currentDisplayableFactory : CurrentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.setRunnable(demoGameRunnable);
                currentDisplayableFactory.setMyCanvas(this);
                OpenGLThreadUtil.getInstance().onResume();
            }
            if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD) || J2MEUtil.isHTML()) {
                final demoGameRunnable : DemoGameRunnable = new DemoGameRunnable(this);
                final currentDisplayableFactory : CurrentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                currentDisplayableFactory.setRunnable(demoGameRunnable);
                currentDisplayableFactory.setMyCanvas(this);
            } else {
                this.runCanvasLoop();
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
        }
        this.logUtil.putF(this.commonStrings.END_RUNNABLE, this, this.commonStrings.RUN);
    }

    // throws Exception
    private function runCanvasLoop() : Void {
        while (this.isRunning()) {
            this.run3();
        }
        this.end();
    }

    // throws Exception
    public function run3() : Void {
        this.loopTimeHelper.setStartTimeTNT();
        this.processGame();
        this.processLoopSleep();
    }

    public override function setRunning(running : Bool) : Void {
        super.setRunning(running);
        try {
            final features : Features = Features.getInstance();
            final openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance();
            if (running) {
            } else {
                if ((features.isDefault(openGLFeatureFactory.OPENGL) || J2MEUtil.isHTML()) || SWTUtil.isSWT) {
                    final currentDisplayableFactory : CurrentDisplayableFactory = CurrentDisplayableFactory.getInstance();
                    currentDisplayableFactory.clearRunnable();
                    this.end();
                }
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.SET_RUNNING, e);
        }
    }

    private static final BOT_GAME_STATS : String = "Bot Game Statistics: ";
    private final baseGameStatistics : BaseGameStatistics;
    // throws Exception
    public function end() : Void {
        final progressCanvas : ProgressCanvas = ProgressCanvasFactory.getInstance();
        final features : Features = Features.getInstance();
        this.baseGameStatistics.add(Std.string(new StringMaker().append(DemoCanvas.BOT_GAME_STATS).append(Std.string(this.baseGameStatistics)).append(CommonSeps.getInstance().NEW_LINE)));
        this.baseGameStatistics.init();
        if (features.isFeature(MainFeatureFactory.getInstance().LOAD_ONDEMAND)) {
            progressCanvas.start();
        }
        this.logUtil.putF("Demo End", this, this.commonStrings.RUN);
        this.close();
        DisplayChangeEventHandler.getInstance().removeListener(this);
        this.stopGameDemo();
    }

    public function setGameState(gameState : GameState) : Void {
    }

    public function getGameState() : GameState {
        return this.gameStateFactory.PLAYING_GAME_STATE;
    }

    public function getGameCanvasRunnableInterface() : AllBinaryGameCanvas {
        return this.gameCanvas;
    }

    public function isDemoLoading() : Bool {
        var gameCanvas : AllBinaryGameCanvas = this.gameCanvas;
        if (gameCanvas == NullGameCanvas.getInstance()) {
            return true;
        } else if (gameCanvas.isInitialized()) {
            return false;
        }
        return true;
    }

    public function getState() : Int {
        return this.state;
    }

    public function setState(state : Int) : Void {
        this.state = state;
    }

    public function isHighScoreSubmitted() : Bool {
        this.logUtil.putF("Wow the AI got a high score!", this, "isHighScoreSubmitted");
        return false;
    }

    public function getRealHighScoresPaintable() : HighScoresPaintable {
        return this.realHighScoresPaintable;
    }

    public function setSpecialAnimationInterface(specialAnimationInterface : SpecialAnimation) : Void {
        specialAnimationInterface.setFrame(0);
        this.specialAnimationInterface = specialAnimationInterface;
    }

    public function getSpecialAnimationInterface() : SpecialAnimation {
        return this.specialAnimationInterface;
    }

    public function setPaintableInterface(paintableInterface : PaintableInterface) : Void {
        this.paintableInterface = paintableInterface;
    }

    public function getPaintableInterface() : PaintableInterface {
        return this.paintableInterface;
    }

    public function setDefaultPaintableInterface(defaultPaintableInterface : Paintable) : Void {
        this.defaultPaintableInterface = defaultPaintableInterface;
    }

    public function getDefaultPaintableInterface() : Paintable {
        return this.defaultPaintableInterface;
    }

    public function getHighScoresFactoryInterface() : HighScoresFactoryInterface {
        return this.highScoresFactoryInterface;
    }

    public function setMenuInputProcessor(menuInputProcessor : BasicMenuInputProcessor) : Void {
        this.menuInputProcessor = menuInputProcessor;
    }

    public function getMenuInputProcessor() : BasicMenuInputProcessor {
        return this.menuInputProcessor;
    }

    public function getMenuForm() : ScrollSelectionForm {
        return this.menuForm;
    }

    public function setMenuForm(menuForm : ScrollSelectionForm) : Void {
        this.menuForm = menuForm;
    }

    public function isInitialized() : Bool {
        return this.initialized;
    }

    public function getOverlayPaintable() : Paintable {
        return this.overlayPaintable;
    }

    public function setBasicGameDemoPaintable(basicGameDemoPaintable : StatePaintable) : Void {
        this.basicGameDemoPaintable = basicGameDemoPaintable;
    }

    public function getBasicGameDemoPaintable() : StatePaintable {
        return this.basicGameDemoPaintable;
    }

    public function setTempWait(tempWait : Int) : Void {
        this.tempWait = tempWait;
    }

    public function getTempWait() : Int {
        return this.tempWait;
    }

    public override function isSingleThread() : Bool {
        return OpenGLFeatureUtil.getInstance().isAnyThreed() || SWTUtil.isSWT;
    }

    public function isRunningInAnotherThread() : Bool {
        final features : Features = Features.getInstance();
        final openGLFeatureFactory : OpenGLFeatureFactory = OpenGLFeatureFactory.getInstance();
        if (features.isDefault(openGLFeatureFactory.OPENGL_AS_GAME_THREAD)) {
            return true;
        } else {
            return this.isRunning();
        }
    }

    public function getGameInitializationInterfaceFactoryInterface() : BasicBuildGameInitializerFactory {
        return this.gameInitializationInterfaceFactoryInterface;
    }

    public static final TYPE : Int = 3;
    public override function getType() : Int {
        return DemoCanvas.TYPE;
    }

    public override function getTitle() : String {
        return super.getTitle();
    }

    public override function isPaused() : Bool {
        return super.isPaused();
    }

}

