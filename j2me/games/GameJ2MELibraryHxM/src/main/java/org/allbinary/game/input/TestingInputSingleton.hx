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
package org.allbinary.game.input;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Graphics;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.AllBinaryGameLayer;
import org.allbinary.graphics.RectangleFactory;
import org.allbinary.graphics.paint.NullPaintable;
import org.allbinary.graphics.paint.PaintableInterface;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.view.ViewPosition;

#if cpp
@:cppFileCode('#include <mutex>')
#end
@:allow(org.allbinary.game.input) class TestingInputSingleton extends AllBinaryGameLayer implements GameInputInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new TestingInputSingleton();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : TestingInputSingleton;
    private static function get_instance() : TestingInputSingleton { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : TestingInputSingleton
    #else
    private static final instance : TestingInputSingleton = new TestingInputSingleton()
    #end
    ;
    public static function getInstance() : TestingInputSingleton {
        return TestingInputSingleton.instance;
    }

    public final inputProcessorArray : haxe.ds.Vector<GameInputProcessor>;
    public function new() {
        super(StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPosition.getInstanceD());
        this.inputProcessorArray = haxe.ds.Vector.fromArrayCopy([for (index in 0...InputFactory.getInstance().MAX) null]);
        this.testInputPaintable = NullPaintable.getInstance();
        GameInputProcessorUtil.init(this.inputProcessorArray);
    }

    private var testInputPaintable : PaintableInterface;
    public function initInputProcessors() : Void {
    }

    public function initInputProcessorsForTestInput(aTestInputInterface : TestInputInterface) : Void {
        final testInputInterface : TestInputInterface = aTestInputInterface;
        this.testInputPaintable = testInputInterface;
        this.inputProcessorArray[Canvas.UP] = new TIS_Anon_initInputProcessorsForT_1ng4bdq(testInputInterface);
        this.inputProcessorArray[Canvas.DOWN] = new TIS_Anon_initInputProcessorsForT_0lzzig4(testInputInterface);
        this.inputProcessorArray[Canvas.LEFT] = new TIS_Anon_initInputProcessorsForT_0fmfm42(testInputInterface);
        this.inputProcessorArray[Canvas.RIGHT] = new TIS_Anon_initInputProcessorsForT_1a3rqj5(testInputInterface);
        this.inputProcessorArray[Canvas.KEY_NUM7] = new TIS_Anon_initInputProcessorsForT_1m1ekxz(testInputInterface);
        this.inputProcessorArray[Canvas.KEY_NUM9] = new TIS_Anon_initInputProcessorsForT_0k0m0cd(testInputInterface);
        GameInputProcessorUtil.init(this.inputProcessorArray);
    }

    // throws Exception
    // synchronized
    public function processInputList(allbinaryLayerManager : AllBinaryLayerManager, list : BasicArrayList) : Void {
        var key : Int = 0;
        var gameKeyEvent : GameKeyEvent = null;
        final size : Int = list.size();
        for (index in 0...size) {
            gameKeyEvent = ((cast list.objectArray[index] : GameKeyEvent));
            key = gameKeyEvent.getKey();
            this.inputProcessorArray[key].processEvent(allbinaryLayerManager, GameKeyEvent.NONE);
        }
    }

    // throws Exception
    // synchronized
    public override function processInput(allbinaryLayerManager : AllBinaryLayerManager) : Void {
        this.processInputList(allbinaryLayerManager, this.getGameKeyEventList());
        this.getGameKeyEventList().clear();
    }

    public override function paint(graphics : Graphics) : Void {
        this.testInputPaintable.paint(graphics);
    }

    public override function implmentsGameInputInterface() : Bool {
        return true;
    }

}

