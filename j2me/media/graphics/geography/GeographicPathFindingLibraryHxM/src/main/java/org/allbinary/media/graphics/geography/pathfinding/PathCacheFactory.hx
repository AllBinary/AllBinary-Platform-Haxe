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
package org.allbinary.media.graphics.geography.pathfinding;

import org.allbinary.logic.StdUtil;
import org.allbinary.util.ABHashtable;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class PathCacheFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_pathFactory = new PathCacheFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_pathFactory : PathCacheFactory;
    private static function get_pathFactory() : PathCacheFactory { ensureJavaStaticFields(); return jvalue_pathFactory; }
    private static function set_pathFactory(v : PathCacheFactory) : PathCacheFactory { ensureJavaStaticFields(); return jvalue_pathFactory = v; }
    private static var pathFactory(get, set) : PathCacheFactory
    #else
    private static var pathFactory : PathCacheFactory = new PathCacheFactory()
    #end
    ;
    private final basicArrayListUtil : BasicArrayListUtil = BasicArrayListUtil.getInstance();
    private final hashtable : ABHashtable<Any, Any> = StdUtil.getInstance().createHashtable();
    public function new() {
    }

    public static function getInstance() : PathCacheFactory {
        return PathCacheFactory.pathFactory;
    }

    public function getSize() : Int {
        return this.hashtable.size();
    }

    public function add(pathId : Null<Int>, list : BasicArrayList) : Void {
        this.hashtable.put(pathId, list);
    }

    public function remove(pathId : Null<Int>) : Void {
        this.hashtable.remove(pathId);
    }

    // throws Exception
    public function removeAll() : Void {
        this.hashtable.clear();
        if (this.hashtable.size() > 0) {
            throw new jre.lang.JavaException("Did not clear");
        }
    }

    // throws Exception
    public function getOrCreate(pathIdInteger : Null<Int>) : BasicArrayList {
        var listCanBeNull : Any = this.hashtable.get(pathIdInteger);
        if (listCanBeNull == null) {
            listCanBeNull = this.basicArrayListUtil.getImmutableInstance();
        }
        return (cast listCanBeNull : BasicArrayList);
    }

}

