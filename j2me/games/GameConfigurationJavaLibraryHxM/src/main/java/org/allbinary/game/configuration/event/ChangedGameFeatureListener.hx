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
package org.allbinary.game.configuration.event;

import org.allbinary.game.configuration.GameConfiguration;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ChangedGameFeatureListener extends BaseChangedGameFeatureListener {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_gameFeatureListener = new ChangedGameFeatureListener();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_gameFeatureListener : ChangedGameFeatureListener;
    private static function get_gameFeatureListener() : ChangedGameFeatureListener { ensureJavaStaticFields(); return jvalue_gameFeatureListener; }
    private static var gameFeatureListener(get, never) : ChangedGameFeatureListener
    #else
    private static final gameFeatureListener : ChangedGameFeatureListener = new ChangedGameFeatureListener()
    #end
    ;
    public static function getInstance() : ChangedGameFeatureListener {
        return ChangedGameFeatureListener.gameFeatureListener;
    }

    public function isChangedGameConfiguration(gameConfiguration : GameConfiguration) : Bool {
        return this.list.contains(gameConfiguration);
    }

    public function new() {
        super();
    }
}

