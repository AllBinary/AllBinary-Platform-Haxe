/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.game.layer;

import org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud;
import org.allbinary.game.combat.destroy.event.DestroyedEvent;
import org.allbinary.game.input.PlayerGameInput;
import org.allbinary.game.input.form.NullRTSFormInputFactory;
import org.allbinary.game.input.form.RTSFormInput;
import org.allbinary.game.layer.capital.Capital;
import org.allbinary.graphics.form.ScrollSelectionForm;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.logic.util.event.AllBinaryEventObject;
import org.allbinary.media.audio.Sound;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class NullRTSLayer extends NullPathFindingLayer implements RTSPlayerLayerInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_RTS_LAYER = new NullRTSLayer();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_RTS_LAYER : NullRTSLayer;
    private static function get_NULL_RTS_LAYER() : NullRTSLayer { ensureJavaStaticFields(); return jvalue_NULL_RTS_LAYER; }
    public static var NULL_RTS_LAYER(get, never) : NullRTSLayer
    #else
    public static final NULL_RTS_LAYER : NullRTSLayer = new NullRTSLayer()
    #end
    ;
    public override function getName() : String {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function processInput(layerManager : AllBinaryLayerManager) : Void {
        throw new jre.lang.JavaException();
    }

    public function initInputProcessors() : Void {
        throw new jre.lang.JavaException();
    }

    public function getGameNotificationHud() : GameNotificationHud {
        throw new jre.lang.JavaException();
    }

    public function getCurrentScrollSelectionForm() : ScrollSelectionForm {
        throw new jre.lang.JavaException();
    }

    public function setCurrentScrollSelectionForm(currentScrollSelectionForm : ScrollSelectionForm) : Void {
        throw new jre.lang.JavaException();
    }

    public function getBuildingScrollSelectionForm() : ScrollSelectionForm {
        throw new jre.lang.JavaException();
    }

    public function getPlayerGameInput() : PlayerGameInput {
        throw new jre.lang.JavaException();
    }

    public function onEvent(eventObject : AllBinaryEventObject) : Void {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function onDestroyed(destroyedEvent : DestroyedEvent) : Void {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function processTick(allBinaryLayerManager : AllBinaryLayerManager) : Void {
        throw new jre.lang.JavaException();
    }

    public function getCapital() : Capital {
        throw new jre.lang.JavaException();
    }

    public function getRTSFormInput() : RTSFormInput {
        return NullRTSFormInputFactory.getInstance();
    }

    public function add(sound : Sound) : Void {
        throw new jre.lang.JavaException();
    }

    public function getPlayerOwnedRTSLayers() : PlayerOwnedRTSLayers {
        throw new jre.lang.JavaException();
    }

    public function implmentsArtificialIntelligenceCompositeInterface() : Bool {
        throw new jre.lang.JavaException();
    }

    public function new() {
        super();
    }
}

