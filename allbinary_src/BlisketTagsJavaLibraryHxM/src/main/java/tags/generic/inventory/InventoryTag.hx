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
package tags.generic.inventory;

import jre.lang.reflect.Method;
//import javax.servlet.jsp.JspTagException;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.system.security.licensing.LicensingException;
import taghelpers.InventoryHelperFactory;
import tags.StoreValidationTransformTag;
import org.allbinary.globals.GLOBALS2;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class InventoryTag extends StoreValidationTransformTag {
    public final logUtil_InventoryTag : LogUtil;
    public function new() {
        super();
        this.logUtil_InventoryTag = LogUtil.getInstance();
    }

    // throws LicensingException
    private function search() : Void {
        try {
            var anyType : Any = new InventoryHelperFactory().getInstanceFor(this.getPropertiesHashMap(), this.pageContext);
            var addressHelperClass : Class<Dynamic> = std.Type.getClass(anyType);
            var method : Method = jre.lang.JavaClass.getMethod(addressHelperClass, "search");
            var result : String = (cast method.invoke(anyType, null) : String);
            pageContext.getOut().print(result);
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to search Inventory by keyword";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_InventoryTag.put(this.commonStrings.EXCEPTION, this, "search()", e);
            }
            try {
                pageContext.getOut().print(error + "<br>");
                pageContext.getOut().print("Exception: " + e + "<br>");
            } catch (e2 : haxe.Exception) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR)) {
                    this.logUtil_InventoryTag.put("Exception in Exception Handling", this, "search()", e);
                }
            }
        }
    }

    // throws LicensingException
    private function viewSummary() : Void {
        try {
            var anyType : Any = new InventoryHelperFactory().getInstanceFor(this.getPropertiesHashMap(), this.pageContext);
            var helperClass : Class<Dynamic> = std.Type.getClass(anyType);
            var method : Method = jre.lang.JavaClass.getMethod(helperClass, "viewSummary");
            var result : String = (cast method.invoke(anyType, null) : String);
            pageContext.getOut().print(result);
        } catch (e : LicensingException) {
            throw e;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to View Summary";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_InventoryTag.put(this.commonStrings.EXCEPTION, this, "viewSummary()", e);
            }
            try {
                pageContext.getOut().print(error + "<br>");
                pageContext.getOut().print("Exception: " + e + "<br>");
            } catch (e2 : haxe.Exception) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR)) {
                    this.logUtil_InventoryTag.put("Exception in Exception Handling", this, "viewSummary())", e);
                }
            }
        }
    }

    // throws JspTagException
    public override function doStartTag() : Int {
        try {
            if (this.getCommand() != null) {
                if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.SEARCH) == 0) {
                    this.setName("Basic Search Inventory View");
                    this.setObjectFile("views.generic.inventory.AutoSearchValidationInventoryView");
                    this.search();
                    return EVAL_BODY_INCLUDE;
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.VIEWSUMMARY) == 0) {
                    this.setName("Basic Inventory View");
                    this.setObjectFile("views.generic.inventory.AutoValidationInventoryView");
                    this.viewSummary();
                    return EVAL_BODY_INCLUDE;
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.VIEW) == 0) {
                    this.setName("Basic Inventory View");
                    this.setObjectFile("views.generic.inventory.AutoValidationInventoryView");
                    return super.doStartTag();
                } else {
                    throw new jre.lang.JavaException("No Such View Command: " + this.getCommand());
                }
            }
            throw new jre.lang.JavaException("Command Null");
        } catch (e : LicensingException) {
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return SKIP_BODY;
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

