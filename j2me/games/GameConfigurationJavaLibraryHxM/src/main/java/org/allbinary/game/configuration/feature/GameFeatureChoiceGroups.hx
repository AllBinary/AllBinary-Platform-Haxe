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
package org.allbinary.game.configuration.feature;

import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GameFeatureChoiceGroups {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_gameFeatureChoiceGroupsExclusive = new GameFeatureChoiceGroups();
            jvalue_gameFeatureChoiceGroupsMultiple = new GameFeatureChoiceGroups();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_gameFeatureChoiceGroupsExclusive : GameFeatureChoiceGroups;
    private static function get_gameFeatureChoiceGroupsExclusive() : GameFeatureChoiceGroups { ensureJavaStaticFields(); return jvalue_gameFeatureChoiceGroupsExclusive; }
    private static function set_gameFeatureChoiceGroupsExclusive(v : GameFeatureChoiceGroups) : GameFeatureChoiceGroups { ensureJavaStaticFields(); return jvalue_gameFeatureChoiceGroupsExclusive = v; }
    private static var gameFeatureChoiceGroupsExclusive(get, set) : GameFeatureChoiceGroups
    #else
    private static var gameFeatureChoiceGroupsExclusive : GameFeatureChoiceGroups = new GameFeatureChoiceGroups()
    #end
    ;
    #if cpp
    private static var jvalue_gameFeatureChoiceGroupsMultiple : GameFeatureChoiceGroups;
    private static function get_gameFeatureChoiceGroupsMultiple() : GameFeatureChoiceGroups { ensureJavaStaticFields(); return jvalue_gameFeatureChoiceGroupsMultiple; }
    private static function set_gameFeatureChoiceGroupsMultiple(v : GameFeatureChoiceGroups) : GameFeatureChoiceGroups { ensureJavaStaticFields(); return jvalue_gameFeatureChoiceGroupsMultiple = v; }
    private static var gameFeatureChoiceGroupsMultiple(get, set) : GameFeatureChoiceGroups
    #else
    private static var gameFeatureChoiceGroupsMultiple : GameFeatureChoiceGroups = new GameFeatureChoiceGroups()
    #end
    ;
    private var hashtable : ABHashtable<Any, Any> = StdUtil.getInstance().createHashtable();
    public function new() {
    }

    public static function getExclusiveInstance() : GameFeatureChoiceGroups {
        return GameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive;
    }

    public static function getMultipleInstance() : GameFeatureChoiceGroups {
        return GameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple;
    }

    public function get() : ABHashtable<Any, Any> {
        return this.hashtable;
    }

    public function add(name : String, list : BasicArrayList) : Void {
        this.hashtable.put(name, list);
    }

}

