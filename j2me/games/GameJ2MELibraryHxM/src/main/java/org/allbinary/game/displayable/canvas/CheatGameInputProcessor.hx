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

import org.allbinary.game.input.GameKeyFactory;
import org.allbinary.game.input.PlayerGameInput;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.input.event.GameKeyEventUtil;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layer.special.SpecialGameInputFactory;
import org.allbinary.game.layer.special.SpecialGameInputInterface;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CheatGameInputProcessor extends PlayerGameInput {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_inputProcessor = SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    private final PROCESS_GAME : String = "processGame";
    private final gameCanvas : AllBinaryGameCanvas;
    #if cpp
    private static var jvalue_inputProcessor : SpecialGameInputInterface;
    private static function get_inputProcessor() : SpecialGameInputInterface { ensureJavaStaticFields(); return jvalue_inputProcessor; }
    private static function set_inputProcessor(v : SpecialGameInputInterface) : SpecialGameInputInterface { ensureJavaStaticFields(); return jvalue_inputProcessor = v; }
    public static var inputProcessor(get, set) : SpecialGameInputInterface
    #else
    public static var inputProcessor : SpecialGameInputInterface = SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT
    #end
    ;
    public function new(gameCanvas : AllBinaryGameCanvas) {
        super(new BasicArrayListD(), new BasicArrayListD(), -1);
        this.gameKeyFactory = GameKeyFactory.getInstance();
        this.gameCanvas = gameCanvas;
    }

    private final gameKeyFactory : GameKeyFactory;
    // synchronized
    public override function update() : Void {
        try {
            final gameLayerManager : AllBinaryGameLayerManager = this.gameCanvas.getLayerManager();
            final list : BasicArrayList = this.getGameKeyEventList();
            final size : Int = list.size();
            for (index in 0...size) {
                final anyType : Any = list.objectArray[index];
                final key : Int = GameKeyEventUtil.getKey(anyType);
                if (key == this.gameKeyFactory.LEVEL_DOWN.getId()) {
                    CheatGameInputProcessor.inputProcessor.strafeLeft();
                    break;
                } else if (key == this.gameKeyFactory.LEVEL_UP.getId()) {
                    CheatGameInputProcessor.inputProcessor.strafeRight();
                    break;
                }
                if (key == this.gameKeyFactory.LEFT.getId()) {
                    CheatGameInputProcessor.inputProcessor.left();
                    break;
                } else if (key == this.gameKeyFactory.RIGHT.getId()) {
                    CheatGameInputProcessor.inputProcessor.right();
                    break;
                } else if (key == this.gameKeyFactory.UP.getId()) {
                    CheatGameInputProcessor.inputProcessor.up();
                    break;
                } else if (key == this.gameKeyFactory.DOWN.getId()) {
                    CheatGameInputProcessor.inputProcessor.down();
                    break;
                } else if (key == this.gameKeyFactory.KEY_NUM1.getId()) {
                    CheatGameInputProcessor.inputProcessor.special1(gameLayerManager, GameKeyEvent.NONE);
                    break;
                } else if (key == this.gameKeyFactory.KEY_NUM3.getId()) {
                    CheatGameInputProcessor.inputProcessor.special2(gameLayerManager, GameKeyEvent.NONE);
                    break;
                }
            }
            list.clear();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
        }
    }

}

