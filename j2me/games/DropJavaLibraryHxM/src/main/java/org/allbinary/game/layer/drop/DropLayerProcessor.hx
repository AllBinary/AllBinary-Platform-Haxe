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
package org.allbinary.game.layer.drop;

import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.layer.BasicLayerProcessor;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class DropLayerProcessor extends BasicLayerProcessor {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_LAYER_PROCESSOR = new DropLayerProcessor();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_LAYER_PROCESSOR : BasicLayerProcessor;
    private static function get_LAYER_PROCESSOR() : BasicLayerProcessor { ensureJavaStaticFields(); return jvalue_LAYER_PROCESSOR; }
    private static var LAYER_PROCESSOR(get, never) : BasicLayerProcessor
    #else
    private static final LAYER_PROCESSOR : BasicLayerProcessor = new DropLayerProcessor()
    #end
    ;
    public function new() {
        super();
    }

    public static function getInstance() : BasicLayerProcessor {
        return DropLayerProcessor.LAYER_PROCESSOR;
    }

    // throws Exception
    public override function process(allBinaryLayerManager : AllBinaryLayerManager) : Void {
        final list : BasicArrayList = this.getList();
        final size : Int = list.size();
        var layerInterface : AllBinaryLayer = null;
        var dropLayerInterface : DropLayerInterface = null;
        for (index in 0...size) {
            layerInterface = (cast list.objectArray[index] : AllBinaryLayer);
            dropLayerInterface = (cast layerInterface : DropLayerInterface);
            layerInterface = (cast dropLayerInterface.getDroppedLayer() : AllBinaryLayer);
            allBinaryLayerManager.append(layerInterface);
        }
        list.clear();
    }

}

