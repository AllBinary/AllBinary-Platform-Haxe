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
class InGameFeatureChoiceGroups {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_gameFeatureChoiceGroupsExclusive = new InGameFeatureChoiceGroups();
            jvalue_gameFeatureChoiceGroupsMultiple = new InGameFeatureChoiceGroups();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_gameFeatureChoiceGroupsExclusive : InGameFeatureChoiceGroups;
    private static function get_gameFeatureChoiceGroupsExclusive() : InGameFeatureChoiceGroups { ensureJavaStaticFields(); return jvalue_gameFeatureChoiceGroupsExclusive; }
    private static function set_gameFeatureChoiceGroupsExclusive(v : InGameFeatureChoiceGroups) : InGameFeatureChoiceGroups { ensureJavaStaticFields(); return jvalue_gameFeatureChoiceGroupsExclusive = v; }
    private static var gameFeatureChoiceGroupsExclusive(get, set) : InGameFeatureChoiceGroups
    #else
    private static var gameFeatureChoiceGroupsExclusive : InGameFeatureChoiceGroups = new InGameFeatureChoiceGroups()
    #end
    ;
    #if cpp
    private static var jvalue_gameFeatureChoiceGroupsMultiple : InGameFeatureChoiceGroups;
    private static function get_gameFeatureChoiceGroupsMultiple() : InGameFeatureChoiceGroups { ensureJavaStaticFields(); return jvalue_gameFeatureChoiceGroupsMultiple; }
    private static function set_gameFeatureChoiceGroupsMultiple(v : InGameFeatureChoiceGroups) : InGameFeatureChoiceGroups { ensureJavaStaticFields(); return jvalue_gameFeatureChoiceGroupsMultiple = v; }
    private static var gameFeatureChoiceGroupsMultiple(get, set) : InGameFeatureChoiceGroups
    #else
    private static var gameFeatureChoiceGroupsMultiple : InGameFeatureChoiceGroups = new InGameFeatureChoiceGroups()
    #end
    ;
    private var hashtable : ABHashtable<Any, Any> = StdUtil.getInstance().createHashtable();
    public function new() {
    }

    public static function getExclusiveInstance() : InGameFeatureChoiceGroups {
        return InGameFeatureChoiceGroups.gameFeatureChoiceGroupsExclusive;
    }

    public static function getMultipleInstance() : InGameFeatureChoiceGroups {
        return InGameFeatureChoiceGroups.gameFeatureChoiceGroupsMultiple;
    }

    public function get() : ABHashtable<Any, Any> {
        return this.hashtable;
    }

    public function add(name : String, list : BasicArrayList) : Void {
        this.hashtable.put(name, list);
    }

}

