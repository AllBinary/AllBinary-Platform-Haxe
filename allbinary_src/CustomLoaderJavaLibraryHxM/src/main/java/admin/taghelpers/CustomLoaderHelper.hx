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
package admin.taghelpers;

import jre.util.HashMap;
//import javax.servlet.jsp.PageContext;
import org.allbinary.globals.AppUrlGlobals;
import org.allbinary.globals.URLGLOBALS;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class CustomLoaderHelper {
    public var logUtil : LogUtil = LogUtil.getInstance();
    public var commonStrings : CommonStrings = CommonStrings.getInstance();
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(CustomLoaderHelper);
        if (args.length == 2) {
            final hashMap : HashMap<Dynamic, Dynamic> = args[0];
            final pageContext : PageContext = args[1];
            this._newCustomLoaderHelper0(hashMap, pageContext);
        }
        else if (args.length == 0) {
            this._newCustomLoaderHelper1();
        }
    }

    private function _newCustomLoaderHelper0(hashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Void {
    }

    private function _newCustomLoaderHelper1() : Void {
    }

    // throws Exception
    public function getWebappPath() : String {
        try {
            return URLGLOBALS.getWebappPath();
        } catch (e : haxe.Exception) {
            return null;
        }
    }

    // throws Exception
    public function setWebappPath(path : String) : Void {
        try {
            var urlGlobals : AppUrlGlobals = new AppUrlGlobals();
            urlGlobals.setWebappPath(path);
            URLGLOBALS.init(urlGlobals);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setWebappPath()", e);
            }
        }
    }

}

