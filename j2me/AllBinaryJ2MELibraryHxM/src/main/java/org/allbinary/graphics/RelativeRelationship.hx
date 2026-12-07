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
package org.allbinary.graphics;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class RelativeRelationship {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_RELATIVE_RELATIONSHIP = new RelativeRelationship(PointFactory.getInstance().ZERO_ZERO, BasicArrayListUtil.getInstance().getImmutableInstance());
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_RELATIVE_RELATIONSHIP : RelativeRelationship;
    private static function get_NULL_RELATIVE_RELATIONSHIP() : RelativeRelationship { ensureJavaStaticFields(); return jvalue_NULL_RELATIVE_RELATIONSHIP; }
    public static var NULL_RELATIVE_RELATIONSHIP(get, never) : RelativeRelationship
    #else
    public static final NULL_RELATIVE_RELATIONSHIP : RelativeRelationship = new RelativeRelationship(PointFactory.getInstance().ZERO_ZERO, BasicArrayListUtil.getInstance().getImmutableInstance())
    #end
    ;
    private var typesAllowedList : BasicArrayList;
    private var x : Int;
    private var y : Int;
    private var z : Int;
    public function new(point : GPoint, typesAllowedList : BasicArrayList) {
        this.x = point.getX();
        this.y = point.getY();
        this.z = point.getZ();
        this.typesAllowedList = typesAllowedList;
    }

    public function getX() : Int {
        return this.x;
    }

    public function getY() : Int {
        return this.y;
    }

    public function getZ() : Int {
        return this.z;
    }

    public function getTypesAllowedList() : BasicArrayList {
        return this.typesAllowedList;
    }

    public function setTypesAllowedList(typesAllowedList : BasicArrayList) : Void {
        this.typesAllowedList = typesAllowedList;
    }

}

