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

//import javax.servlet.jsp.JspTagException;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class StoreValidationTransformTag extends ValidationTransformTag {
    public final logUtil_StoreValidationTransformTag : LogUtil;
    private var storeName_StoreValidationTransformTag : String = null;
    public function new() {
        super();
        this.logUtil_StoreValidationTransformTag = LogUtil.getInstance();
    }

    public override function setStoreName(value : String) : Void {
        this.storeName_StoreValidationTransformTag = value;
        this.getPropertiesHashMap().put(StoreFrontData.getInstance().NAME, this.storeName_StoreValidationTransformTag);
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
                this.logUtil_StoreValidationTransformTag.putF("Tag Start", this, tagStrings.DO_START_TAG);
            }
            return super.doStartTag();
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

