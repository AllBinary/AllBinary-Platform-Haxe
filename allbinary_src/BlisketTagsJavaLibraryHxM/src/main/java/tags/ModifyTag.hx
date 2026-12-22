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
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.jsp.JspTagException;
import admin.taghelpers.TagHelperFactoryInterface;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.system.security.licensing.LicensingException;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class ModifyTag extends HelperTag {
    public final logUtil_ModifyTag : LogUtil;
    public function new(tagHelperFactoryInterface : TagHelperFactoryInterface) {
        super(tagHelperFactoryInterface);
        this.logUtil_ModifyTag = LogUtil.getInstance();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
            this.logUtil_ModifyTag.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
    }

    // throws LicensingException
    public function insert() : String {
        try {
            var helperClass : Class<Dynamic> = std.Type.getClass(this.getHelper());
            var method : Method = jre.lang.JavaClass.getMethod(helperClass, "insert");
            var result : String = (cast method.invoke(this.getHelper(), null) : String);
            return result;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to insert";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_ModifyTag.put(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error;
        }
    }

    // throws LicensingException
    public function delete() : String {
        try {
            var helperClass : Class<Dynamic> = std.Type.getClass(this.getHelper());
            var method : Method = jre.lang.JavaClass.getMethod(helperClass, commonStrings.delete);
            var result : String = (cast method.invoke(this.getHelper(), null) : String);
            return result;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to delete";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_ModifyTag.put(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error;
        }
    }

    // throws LicensingException
    public function update() : String {
        try {
            var helperClass : Class<Dynamic> = std.Type.getClass(this.getHelper());
            var method : Method = jre.lang.JavaClass.getMethod(helperClass, "update");
            var result : String = (cast method.invoke(this.getHelper(), null) : String);
            return result;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to update";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_ModifyTag.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
    }

    // throws JspTagException
    public function doStartTag() : Int {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
                var request : HttpServletRequest = (cast this.pageContext.getRequest() : HttpServletRequest);
                var stringBuffer : StringMaker = new StringMaker();
                stringBuffer.append("Command: ");
                stringBuffer.append(this.getCommand());
                stringBuffer.append(" Request URI: ");
                stringBuffer.append(request.getRequestURI());
                this.logUtil_ModifyTag.putF(Std.string(stringBuffer), this, tagStrings.DO_START_TAG);
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
            }
            if (this.getCommand() != null) {
                this.setHelper();
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                if (jre.lang.JavaObject.compareTo(this.getCommand(), commonStrings.INSERT) == 0) {
                    var output : String = this.insert();
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)) {
                        this.pageContext.getOut().print(output + "<br />");
                    }
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), commonStrings.DELETE) == 0) {
                    var output : String = this.delete();
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)) {
                        this.pageContext.getOut().print(output + "<br />");
                    }
                } else if (jre.lang.JavaObject.compareTo(this.getCommand(), commonStrings.UPDATE) == 0) {
                    var output : String = this.update();
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)) {
                        this.pageContext.getOut().print(output + "<br />");
                    }
                }
            }
            return this.EVAL_BODY_INCLUDE;
        } catch (e : LicensingException) {
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return SKIP_BODY;
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

