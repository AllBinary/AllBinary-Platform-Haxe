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

import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GroupFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GroupFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : GroupFactory;
    private static function get_instance() : GroupFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GroupFactory
    #else
    private static final instance : GroupFactory = new GroupFactory()
    #end
    ;
    public static function getInstance() : GroupFactory {
        return GroupFactory.instance;
    }

    public final NULL_GROUP_ARRAY : haxe.ds.Vector<Group> = haxe.ds.Vector.fromArrayCopy([for (index in 0...0) null]);
    private final list : BasicArrayList = new BasicArrayListD();
    private var index : Int = 0;
    public function getNextGroup() : Group {
        final group : Group = (cast this.list.objectArray[this.index] : Group);
        this.index++;
        return group;
    }

    public function getNextGroupByName(name : String) : Group {
        final group : Group = this.getNextGroup();
        group.setName(name);
        return group;
    }

    public function init(groups : Int, nameArray : haxe.ds.Vector<String>) : Void {
        final stringMaker : StringMaker = new StringMaker();
        final stringUtil : StringUtil = StringUtil.getInstance();
        final TEAM : String = "Team ";
        this.list.clear();
        this.index = 0;
        var size : Int = this.list.size();
        var name : String = null;
        while (size < groups) {
            name = stringUtil.EMPTY_STRING;
            if (size < nameArray.length) {
                name = nameArray[size];
            } else {
                stringMaker.delete(0, stringMaker.length());
                name = Std.string(stringMaker.append(TEAM).appendint(size));
            }
            this.list.add(new Group(name, ((((size + 3)) << 16) >> 16)));
            size++;
        }
    }

    public function new() {
    }
}

