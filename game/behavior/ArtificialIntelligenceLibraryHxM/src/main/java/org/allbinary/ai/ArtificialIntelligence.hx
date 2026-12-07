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
package org.allbinary.ai;

import org.allbinary.layer.AllBinaryLayerManager;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ArtificialIntelligence implements ArtificialIntelligenceInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ArtificialIntelligence();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static final AI_ID : Int = 2;
    #if cpp
    private static var jvalue_instance : ArtificialIntelligence;
    private static function get_instance() : ArtificialIntelligence { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ArtificialIntelligence
    #else
    private static final instance : ArtificialIntelligence = new ArtificialIntelligence()
    #end
    ;
    public static function getInstance() : ArtificialIntelligence {
        return ArtificialIntelligence.instance;
    }

    public function new() {
    }

    // throws Exception
    public function processAI(layerManager : AllBinaryLayerManager) : Void {
    }

    public function getId() : Int {
        return 1;
    }

}

