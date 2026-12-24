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
package org.allbinary.logic.visual.transform.info;

import jre.util.HashMap;
//import javax.servlet.jsp.PageContext;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.business.context.modules.storefront.StoreFrontInterface;
import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS;
import org.allbinary.globals.URLGLOBALS;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class TransformInfoHttpStore extends TransformInfoHttp implements TransformInfoHttpStoreInterface {
    public var logUtil_TransformInfoHttpStore : LogUtil;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TransformInfoHttpStore);
        if (args.length == 2) {
            final propertiesHashMap : HashMap<Dynamic, Dynamic> = args[0];
            final pageContext : PageContext = args[1];
            super(propertiesHashMap, pageContext, true);
        this.logUtil_TransformInfoHttpStore = LogUtil.getInstance();
            this._newTransformInfoHttpStore0(propertiesHashMap, pageContext);
        }
        else if (args.length == 3 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "HashMap" : (args[0] == null || Std.isOfType(args[0], HashMap))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "HashMap" : (args[1] == null || Std.isOfType(args[1], HashMap))) && (jdeclared != null && jdeclared[2] != null ? jdeclared[2] == "PageContext" : (args[2] == null || Std.isOfType(args[2], PageContext)))) {
            final databaseHashMap : HashMap<Dynamic, Dynamic> = args[0];
            final propertiesHashMap : HashMap<Dynamic, Dynamic> = args[1];
            final pageContext : PageContext = args[2];
            super(databaseHashMap, propertiesHashMap, pageContext);
        this.logUtil_TransformInfoHttpStore = LogUtil.getInstance();
            this._newTransformInfoHttpStore1(databaseHashMap, propertiesHashMap, pageContext);
        }
        else if (args.length == 3) {
            final storeFrontInterface : StoreFrontInterface = args[0];
            final propertiesHashMap : HashMap<Dynamic, Dynamic> = args[1];
            final pageContext : PageContext = args[2];
            super(propertiesHashMap, pageContext);
        this.logUtil_TransformInfoHttpStore = LogUtil.getInstance();
            this._newTransformInfoHttpStore2(storeFrontInterface, propertiesHashMap, pageContext);
        }
    }

    private function _newTransformInfoHttpStore0(propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_TransformInfoHttpStore.putF("Properties HashMap: " + Std.string(propertiesHashMap), this, this.commonStrings.CONSTRUCTOR);
        }
    }

    private function _newTransformInfoHttpStore1(databaseHashMap : HashMap<Dynamic, Dynamic>, propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            var stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append("Database HashMap: ");
            stringBuffer.append(Std.string(databaseHashMap));
            stringBuffer.append("\nProperties HashMap: ");
            stringBuffer.append(Std.string(propertiesHashMap));
            this.logUtil_TransformInfoHttpStore.putF(Std.string(stringBuffer), this, "Constructor(HashMap, HashMap , PageContext)");
        }
        this.setStoreName_String((cast databaseHashMap.get(StoreFrontData.getInstance().NAME) : String));
    }

    private function _newTransformInfoHttpStore2(storeFrontInterface : StoreFrontInterface, propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_TransformInfoHttpStore.putF("Properties HashMap: " + Std.string(propertiesHashMap), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setStoreName(storeFrontInterface.getName());
    }

    // throws Exception
    private function getPath() : String {
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(URLGLOBALS.getMainPath());
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH);
        stringBuffer.append(this.getStoreName());
        stringBuffer.append(AbPathData.getInstance().SEPARATOR);
        return Std.string(stringBuffer);
    }

    // throws Exception
    public override function getTemplateFilePath() : AbPath {
        return new AbPath(this.getPath(), this.getTemplateFile());
    }

    // throws Exception
    public override function getObjectConfigFilePath() : AbPath {
        return new AbPath(this.getPath(), this.getObjectConfigFile());
    }

    // throws Exception
    public override function getDataFilePath() : AbPath {
        return new AbPath(this.getPath(), this.getDataFile());
    }

    public override function setStoreName_String(value : String) : Void {
        super.setStoreName_String(value);
    }

    public override function getStoreName_() : String {
        return super.getStoreName_();
    }

}

