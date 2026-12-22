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
package admin.tags;

//import javax.servlet.jsp.tagext.Tag;
import org.allbinary.logic.string.StringMaker;
import tags.HelperTag;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ParentInventoryTagHelper {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ParentInventoryTagHelper();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : ParentInventoryTagHelper;
    private static function get_instance() : ParentInventoryTagHelper { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ParentInventoryTagHelper
    #else
    private static final instance : ParentInventoryTagHelper = new ParentInventoryTagHelper()
    #end
    ;
    public static function getInstance() : ParentInventoryTagHelper {
        return ParentInventoryTagHelper.instance;
    }

    // throws Exception
    public function isValid(tagClass : Any, parentTag : Tag) : Void {
        if (parentTag == null) {
            throw new jre.lang.JavaException("Must have parent tag.");
        } else if (!(Std.isOfType(parentTag, HelperTag))) {
            var stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append("Must have at least a ");
            stringBuffer.append("tags.HelperTag");
            stringBuffer.append(" as parent");
            stringBuffer.append("and not: ");
            stringBuffer.append(std.Type.getClassName(std.Type.getClass(parentTag)));
            throw new jre.lang.JavaException(Std.string(stringBuffer));
        }
    }

    public function new() {
    }
}

