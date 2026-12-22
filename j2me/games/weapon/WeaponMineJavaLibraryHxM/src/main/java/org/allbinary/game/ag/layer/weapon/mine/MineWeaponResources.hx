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
package org.allbinary.game.ag.layer.weapon.mine;

import org.allbinary.game.layer.resources.BasicGameResources;
import org.allbinary.logic.NullUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class MineWeaponResources extends BasicGameResources {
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
    public static function getInstance() : MineWeaponResources {
        if (MineWeaponResources.instance == NullUtil.getInstance().NULL_OBJECT) {
            MineWeaponResources.instance = new MineWeaponResources();
        }
        return (cast MineWeaponResources.instance : MineWeaponResources);
    }

    public final DROP_TEXT_RESOURCE : String = "/mine_drop_text_20_by_20.png";
    public final DROP_RESOURCE : String = "/mine_drop_20_by_20.png";
    public final DROP_ICON_RESOURCE : String = "/mine_drop_icon_20_by_20.png";
    public function new() {
        super();
        final ROOT : String = "/mine";
        final SMALL : String = "_20_by_20.png";
        final MEDIUM : String = SMALL;
        final SIZE_FOUR : String = SMALL;
        final SIZE_FIVE : String = SMALL;
        final SIZE_SIX : String = SMALL;
        final SIZE : haxe.ds.Vector<String> = haxe.ds.Vector.fromArrayCopy(([SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX] : Array<String>));
        super.init(ROOT, SIZE);
    }

}

