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

import jre.lang.reflect.Method;
//import javax.servlet.jsp.JspTagException;
//import javax.servlet.jsp.tagext.TagSupport;
import admin.taghelpers.StoreFrontsHelperFactory;
import admin.taghelpers.StoreFrontsRequestHelperFactory;
import org.allbinary.business.context.modules.storefront.StoreFrontData;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.LicensingException;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class StoreFrontsTag extends TableTag {
    public final logUtil_StoreFrontsTag : LogUtil;
    public function new() {
        super();
        this.logUtil_StoreFrontsTag = LogUtil.getInstance();
        this.setTagHelperFactory(new StoreFrontsHelperFactory());
        this.setTagRequestHelperFactory(new StoreFrontsRequestHelperFactory());
    }

    // throws LicensingException
    private function generateSelect() : String {
        try {
            var anyType : Any = this.getTagHelperFactoryInterface().getInstanceFor(this.getPropertiesHashMap(), pageContext);
            var method : Method = jre.lang.JavaClass.getMethod(std.Type.getClass(anyType), "generateSelect");
            var result : String = (cast method.invoke(anyType, null) : String);
            return result;
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to generate storefronts select";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_StoreFrontsTag.put(this.commonStrings.EXCEPTION, this, "generateSelect()", e);
            }
            return error;
        }
    }

    // throws LicensingException
    private function install() : String {
        try {
            var anyType : Any = this.getTagRequestHelperFactoryInterface().getInstanceFor(this.getPropertiesHashMap(), pageContext);
            var method : Method = jre.lang.JavaClass.getMethod(std.Type.getClass(anyType), "install");
            var result : String = (cast method.invoke(anyType, null) : String);
            return result;
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to generate storefronts select";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_StoreFrontsTag.put(this.commonStrings.EXCEPTION, this, "generateSelect()", e);
            }
            return error;
        }
    }

    // throws LicensingException
    private function sendStoreCreatedEmails() : String {
        try {
            var anyType : Any = this.getTagRequestHelperFactoryInterface().getInstanceFor(this.getPropertiesHashMap(), pageContext);
            var method : Method = jre.lang.JavaClass.getMethod(std.Type.getClass(anyType), "sendStoreCreatedEmails");
            var result : String = (cast method.invoke(anyType, null) : String);
            return result;
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to send email";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_StoreFrontsTag.put(this.commonStrings.EXCEPTION, this, "sendStoreCreatedEmails()", e);
            }
            return error;
        }
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            if (this.isEnabled()) {
                if (this.getCommand() != null) {
                    var storeFrontData : StoreFrontData = StoreFrontData.getInstance();
                    if (jre.lang.JavaObject.compareTo(this.getCommand(), storeFrontData.SELECT) == 0) {
                        this.pageContext.getOut().print(this.generateSelect());
                    } else if (jre.lang.JavaObject.compareTo(this.getCommand(), storeFrontData.INSTALL) == 0) {
                        this.getPropertiesHashMap().put("current", this.getCurrent());
                        this.getPropertiesHashMap().put("total", this.getTotal());
                        if (jre.lang.JavaObject.intValue(this.getCurrent()) == jre.lang.JavaObject.intValue(this.getTotal())) {
                            return TagSupport.EVAL_BODY_INCLUDE;
                        }
                        this.install();
                    } else if (jre.lang.JavaObject.compareTo(this.getCommand(), storeFrontData.INSTALL_COMPLETE) == 0) {
                        this.sendStoreCreatedEmails();
                    } else {
                        return super.doStartTag();
                    }
                }
            }
            return SKIP_BODY;
        } catch (e : LicensingException) {
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return SKIP_BODY;
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

