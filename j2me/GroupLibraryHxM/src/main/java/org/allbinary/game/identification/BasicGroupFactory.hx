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
package org.allbinary.game.identification;

import org.allbinary.logic.NullUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class BasicGroupFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : BasicGroupFactory {
        if (BasicGroupFactory.instance == NullUtil.getInstance().NULL_OBJECT) {
            BasicGroupFactory.instance = new BasicGroupFactory();
        }
        return (cast BasicGroupFactory.instance : BasicGroupFactory);
    }

    public final NAME : String = "GROUP_NAME";
    public final NO_SUCH_GROUP : String = "No Such Group: ";
    public final GOOD : Group = new Group("Good Guys", 0);
    public final ENEMY : Group = new Group("Bad Guys", 1);
    public final ENEMY_ON_LEVEL : Group = new Group("Bad Guys on Level", 2);
    public final NONE : Group = new Group("Not On A Team", 3);
    public final GOOD_ARRAY : haxe.ds.Vector<Group>;
    public final ENEMY_ARRAY : haxe.ds.Vector<Group>;
    public final ENEMY_ON_LEVEL_ARRAY : haxe.ds.Vector<Group>;
    public final NONE_ARRAY : haxe.ds.Vector<Group>;
    public function new() {
        this.GOOD_ARRAY = haxe.ds.Vector.fromArrayCopy(([this.GOOD] : Array<Group>));
        this.ENEMY_ARRAY = haxe.ds.Vector.fromArrayCopy(([this.ENEMY] : Array<Group>));
        this.ENEMY_ON_LEVEL_ARRAY = haxe.ds.Vector.fromArrayCopy(([this.ENEMY, this.ENEMY_ON_LEVEL] : Array<Group>));
        this.NONE_ARRAY = haxe.ds.Vector.fromArrayCopy(([this.NONE] : Array<Group>));
    }
}

