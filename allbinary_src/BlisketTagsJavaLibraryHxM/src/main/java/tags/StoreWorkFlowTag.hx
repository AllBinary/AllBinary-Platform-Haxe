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
package tags;

import jre.lang.reflect.Method;
//import javax.servlet.jsp.JspTagException;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.LicensingException;
import org.allbinary.logic.visual.transform.info.TransformInfoData;
import taghelpers.StoreTagWorkFlowHelperFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

//and hidden field removal
class StoreWorkFlowTag extends HelperTag {
    public final logUtil_StoreWorkFlowTag : LogUtil;
    private var viewName : String = null;
    private var viewFile : String = null;
    public function new() {
        super(new StoreTagWorkFlowHelperFactory());
        this.logUtil_StoreWorkFlowTag = LogUtil.getInstance();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
            this.logUtil_StoreWorkFlowTag.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
    }

    public function setName(value : String) : Void {
        this.viewName = value;
        this.getPropertiesHashMap().put(TransformInfoData.getInstance().NAME, this.viewName);
    }

    // throws Exception
    private function process() : Int {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
                this.logUtil_StoreWorkFlowTag.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
            }
            var helperClass : Class<Dynamic> = std.Type.getClass(this.getHelper());
            var method : Method = jre.lang.JavaClass.getMethod(helperClass, commonStrings.PROCESS);
            var result : Null<Int> = (cast method.invoke(this.getHelper(), null) : Null<Int>);
            return jre.lang.JavaNumber.toInt(result);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_StoreWorkFlowTag.put(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            throw e;
        }
    }

    // throws JspTagException
    public function doStartTag() : Int {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
                this.logUtil_StoreWorkFlowTag.putF(this.commonStrings.START, this, tagStrings.DO_START_TAG);
            }
            this.setHelper();
            return this.process();
        } catch (e : LicensingException) {
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return SKIP_BODY;
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

