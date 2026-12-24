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
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.jsp.PageContext;
import org.allbinary.business.context.AbContext;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS;
import org.allbinary.globals.URLGLOBALS;
import org.allbinary.logic.communication.http.request.RequestParams;
import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlData;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class TransformInfoHttp extends TransformInfo implements TransformInfoHttpInterface {
    public var logUtil_TransformInfoHttp : LogUtil;
    private var abContext : AbContext;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TransformInfoHttp);
        if (args.length == 3 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "HashMap" : (args[0] == null || Std.isOfType(args[0], HashMap))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "PageContext" : (args[1] == null || Std.isOfType(args[1], PageContext))) && Std.isOfType(args[2], Bool)) {
            final propertiesHashMap : HashMap<Dynamic, Dynamic> = args[0];
            final pageContext : PageContext = args[1];
            final crud : Bool = args[2];
            super();
        this.logUtil_TransformInfoHttp = LogUtil.getInstance();
            this._newTransformInfoHttp0(propertiesHashMap, pageContext, crud);
        }
        else if (args.length == 3 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "HttpServletRequest" : (args[0] == null || Std.isOfType(args[0], HttpServletRequest))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "HashMap" : (args[1] == null || Std.isOfType(args[1], HashMap))) && (jdeclared != null && jdeclared[2] != null ? jdeclared[2] == "PageContext" : (args[2] == null || Std.isOfType(args[2], PageContext)))) {
            final request : HttpServletRequest = args[0];
            final propertiesHashMap : HashMap<Dynamic, Dynamic> = args[1];
            final pageContext : PageContext = args[2];
            super();
        this.logUtil_TransformInfoHttp = LogUtil.getInstance();
            this._newTransformInfoHttp1(request, propertiesHashMap, pageContext);
        }
        else if (args.length == 3) {
            final databaseHashMap : HashMap<Dynamic, Dynamic> = args[0];
            final propertiesHashMap : HashMap<Dynamic, Dynamic> = args[1];
            final pageContext : PageContext = args[2];
            super();
        this.logUtil_TransformInfoHttp = LogUtil.getInstance();
            this._newTransformInfoHttp2(databaseHashMap, propertiesHashMap, pageContext);
        }
        else if (args.length == 2) {
            final propertiesHashMap : HashMap<Dynamic, Dynamic> = args[0];
            final pageContext : PageContext = args[1];
            super();
        this.logUtil_TransformInfoHttp = LogUtil.getInstance();
            this._newTransformInfoHttp3(propertiesHashMap, pageContext);
        }
        else if (args.length == 1) {
            final parentViewOfThisTransformInfoInterface : TransformInfoHttp = args[0];
            super();
        this.logUtil_TransformInfoHttp = LogUtil.getInstance();
            this._newTransformInfoHttp4(parentViewOfThisTransformInfoInterface);
        }
    }

    private function _newTransformInfoHttp0(propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext, crud : Bool) : Void {
        this.abContext = new AbContext(propertiesHashMap, pageContext);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_TransformInfoHttp.putF("Properties HashMap: " + Std.string(propertiesHashMap), this, "Constructor(HashMap, PageContext, boolean)");
        }
        this.override_(propertiesHashMap);
    }

    private function _newTransformInfoHttp1(request : HttpServletRequest, propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Void {
        this.abContext = new AbContext(propertiesHashMap, pageContext);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_TransformInfoHttp.putF("Properties HashMap: " + Std.string(propertiesHashMap), this, "Constructor(HttpServletRequest, HashMap, PageContext)");
        }
        this.set(new RequestParams((cast request : HttpServletRequest)).toHashMap());
        this.override_(propertiesHashMap);
    }

    private function _newTransformInfoHttp2(databaseHashMap : HashMap<Dynamic, Dynamic>, propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Void {
        this.abContext = new AbContext(propertiesHashMap, pageContext);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_TransformInfoHttp.putF("Properties HashMap: " + Std.string(propertiesHashMap), this, "Constructor(HashMap, HashMap, PageContext)");
        }
        this.set(databaseHashMap);
    }

    private function _newTransformInfoHttp3(propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Void {
        this.abContext = new AbContext(propertiesHashMap, pageContext);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_TransformInfoHttp.putF("Properties HashMap: " + Std.string(propertiesHashMap), this, "Constructor(HashMap, PageContext)");
        }
        this.set(propertiesHashMap);
    }

    private function _newTransformInfoHttp4(parentViewOfThisTransformInfoInterface : TransformInfoHttp) : Void {
        this.abContext = new AbContext(parentViewOfThisTransformInfoInterface.getPropertiesHashMap(), parentViewOfThisTransformInfoInterface.getPageContext());
    }

    // throws Exception
    private function set(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_TransformInfoHttp.putF("Properties HashMap: " + Std.string(hashMap), this, "set()");
        }
        var transformInfoData : TransformInfoData = TransformInfoData.getInstance();
        this.setName((cast hashMap.get(transformInfoData.NAME) : String));
        this.setStoreName_String((cast hashMap.get(StoreFrontData.getInstance().NAME) : String));
        this.setObjectFile((cast hashMap.get(transformInfoData.OBJECTFILENAME) : String));
        this.setObject((cast hashMap.get(transformInfoData.OBJECT) : String));
        var stringValidationUtil : StringValidationUtil = StringValidationUtil.getInstance();
        var objectConfigString : String = (cast hashMap.get(transformInfoData.OBJECTCONFIG) : String);
        if (stringValidationUtil.isValidRequired(objectConfigString, 10, AbSqlData.MAXBLOB)) {
            this.setObjectConfig(objectConfigString);
        } else {
            this.setObjectConfig(Std.string(new TransformInfoObjectConfig(this)));
        }
        if (!stringValidationUtil.isEmpty((cast hashMap.get(transformInfoData.OBJECTCONFIGFILENAME) : String))) {
            this.setObjectConfigFile((cast hashMap.get(transformInfoData.OBJECTCONFIGFILENAME) : String));
        }
        this.setTemplateFile((cast hashMap.get(transformInfoData.TEMPLATEFILENAME) : String));
        this.setTemplate((cast hashMap.get(transformInfoData.TEMPLATE) : String));
        this.setDataFile((cast hashMap.get(transformInfoData.DATAFILENAME) : String));
        this.setData((cast hashMap.get(transformInfoData.DATA) : String));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY)) {
            this.logUtil_TransformInfoHttp.putF(this.log(), this, "set()");
        }
    }

    public function getWeblisketSession() : WeblisketSessionInterface {
        return this.abContext.getWeblisketSession();
    }

    public function getPageContext() : PageContext {
        return this.abContext.getPageContext();
    }

    public function getPropertiesHashMap() : HashMap<Dynamic, Dynamic> {
        return this.abContext.getPropertiesHashMap();
    }

    // throws Exception
    public override function getTemplateFilePath() : AbPath {
        return new AbPath(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH, this.getTemplateFile());
    }

    // throws Exception
    public override function getObjectConfigFilePath() : AbPath {
        return new AbPath(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH, this.getObjectConfigFile());
    }

    // throws Exception
    public override function getDataFilePath() : AbPath {
        return new AbPath(URLGLOBALS.getMainPath() + FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH, this.getDataFile());
    }

}

