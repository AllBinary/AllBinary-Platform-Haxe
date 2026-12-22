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
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.jsp.JspTagException;
import admin.taghelpers.TagHelperFactoryInterface;
import org.allbinary.logic.communication.http.request.AbResponseHandler;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.SqlStrings;
import org.allbinary.logic.java.bool.BooleanUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.logic.system.security.licensing.LicensingException;
import tags.PropertiesTag;
import org.allbinary.globals.GLOBALS2;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class TableTag extends PropertiesTag {
    public final logUtil_TableTag : LogUtil;
    private var enabled : String = null;
    private var tagHelperFactoryInterface : TagHelperFactoryInterface = null;
    private var tagRequestHelperFactoryInterface : TagHelperFactoryInterface = null;
    private var requestObject : Any = null;
    private var current : Null<Int> = null;
    private var total : Null<Int> = null;
    public function new() {
        super();
        this.logUtil_TableTag = LogUtil.getInstance();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
            this.logUtil_TableTag.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
    }

    public function setIsSelected(enabled : String) : Void {
        this.enabled = enabled;
    }

    // throws Exception
    public function isEnabled() : Bool {
        if (!StringValidationUtil.getInstance().isEmpty(this.enabled)) {
            if (BooleanUtil.getInstance().getFromString(this.enabled) || Reflect.compare(this.enabled, "on") == 0) {
                return true;
            }
        }
        return false;
    }

    public function setTagHelperFactory(tagHelperFactoryInterface : TagHelperFactoryInterface) : Void {
        this.tagHelperFactoryInterface = tagHelperFactoryInterface;
    }

    public function getTagHelperFactoryInterface() : TagHelperFactoryInterface {
        return this.tagHelperFactoryInterface;
    }

    public function setTagRequestHelperFactory(tagHelperFactoryInterface : TagHelperFactoryInterface) : Void {
        this.tagRequestHelperFactoryInterface = tagHelperFactoryInterface;
    }

    public function getTagRequestHelperFactoryInterface() : TagHelperFactoryInterface {
        return this.tagRequestHelperFactoryInterface;
    }

    public function setCurrent(current : Null<Int>) : Void {
        this.current = current;
    }

    public function getCurrent() : Null<Int> {
        return this.current;
    }

    public function setTotal(total : Null<Int>) : Void {
        this.total = total;
    }

    public function getTotal() : Null<Int> {
        return this.total;
    }

    // throws LicensingException
    public function drop() : String {
        try {
            final anyType : Any = this.getTagHelperFactoryInterface().getInstanceFor(this.getPropertiesHashMap(), pageContext);
            var addressHelperClass : Class<Dynamic> = std.Type.getClass(anyType);
            var method : Method = jre.lang.JavaClass.getMethod(addressHelperClass, "drop");
            var result : String = (cast method.invoke(anyType, null) : String);
            return result;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to drop table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_TableTag.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error;
        }
    }

    // throws LicensingException
    public function create() : String {
        try {
            final anyType : Any = this.getTagHelperFactoryInterface().getInstanceFor(this.getPropertiesHashMap(), pageContext);
            var addressHelperClass : Class<Dynamic> = std.Type.getClass(anyType);
            var method : Method = jre.lang.JavaClass.getMethod(addressHelperClass, "create");
            var result : String = (cast method.invoke(anyType, null) : String);
            return result;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to create table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_TableTag.put(this.commonStrings.EXCEPTION, this, "create()", e);
            }
            return error;
        }
    }

    // throws LicensingException
    public function restore() : String {
        try {
            final anyType : Any = this.getTagHelperFactoryInterface().getInstanceFor(this.getPropertiesHashMap(), pageContext);
            var addressHelperClass : Class<Dynamic> = std.Type.getClass(anyType);
            var method : Method = jre.lang.JavaClass.getMethod(addressHelperClass, "restore");
            var result : String = (cast method.invoke(anyType, null) : String);
            return result;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to restore backup";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_TableTag.put(this.commonStrings.EXCEPTION, this, "restore()", e);
            }
            return error;
        }
    }

    // throws LicensingException
    public function backup() : String {
        try {
            final anyType : Any = this.getTagHelperFactoryInterface().getInstanceFor(this.getPropertiesHashMap(), pageContext);
            var addressHelperClass : Class<Dynamic> = std.Type.getClass(anyType);
            var method : Method = jre.lang.JavaClass.getMethod(addressHelperClass, "backup");
            var result : String = (cast method.invoke(anyType, null) : String);
            return result;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to make backup";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_TableTag.put(this.commonStrings.EXCEPTION, this, "backup()", e);
            }
            return error;
        }
    }

    // throws LicensingException
    public function insert() : String {
        try {
            var helperClass : Class<Dynamic> = std.Type.getClass(this.requestObject);
            var method : Method = jre.lang.JavaClass.getMethod(helperClass, "insert");
            var result : String = (cast method.invoke(this.requestObject, null) : String);
            return result;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to insert";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_TableTag.put(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error;
        }
    }

    // throws LicensingException
    public function delete() : String {
        try {
            var helperClass : Class<Dynamic> = std.Type.getClass(this.requestObject);
            var method : Method = jre.lang.JavaClass.getMethod(helperClass, commonStrings.delete);
            var result : String = (cast method.invoke(this.requestObject, null) : String);
            return result;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to delete";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_TableTag.put(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error;
        }
    }

    // throws LicensingException
    public function update() : String {
        try {
            var helperClass : Class<Dynamic> = std.Type.getClass(this.requestObject);
            var method : Method = jre.lang.JavaClass.getMethod(helperClass, "update");
            var result : String = (cast method.invoke(this.requestObject, null) : String);
            return result;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to update";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil_TableTag.put(this.commonStrings.EXCEPTION, this, "update()", e);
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
                stringBuffer.append("TableTag Helper: ");
                stringBuffer.append(std.Type.getClassName(std.Type.getClass(this.getTagHelperFactoryInterface())));
                stringBuffer.append(" Request URI: ");
                stringBuffer.append(request.getRequestURI());
                this.logUtil_TableTag.putF(Std.string(stringBuffer), this, this.tagStrings.DO_START_TAG);
            }
            if (this.getTagRequestHelperFactoryInterface() != null) {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
                    this.logUtil_TableTag.putF("TableTag RequestHelper: " + std.Type.getClassName(std.Type.getClass(this.getTagRequestHelperFactoryInterface())), this, this.tagStrings.DO_START_TAG);
                }
            } else {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
                    this.logUtil_TableTag.putF("TableTag RequestHelper: null", this, this.tagStrings.DO_START_TAG);
                }
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG)) {
                this.logUtil_TableTag.putF("TableTag this.getCommand(): " + this.getCommand(), this, tagStrings.DO_START_TAG);
            }
            if (this.isEnabled()) {
                if (this.getCommand() != null) {
                    if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0 || jre.lang.JavaObject.compareTo(this.getCommand(), SqlStrings.getInstance().INSERT_INTO) == 0 || jre.lang.JavaObject.compareTo(this.getCommand(), commonStrings.DELETE) == 0 || jre.lang.JavaObject.compareTo(this.getCommand(), commonStrings.UPDATE) == 0 || jre.lang.JavaObject.compareTo(this.getCommand(), SqlStrings.getInstance().UPDATE) == 0) {
                        this.requestObject = this.getTagRequestHelperFactoryInterface().getInstanceFor(this.getPropertiesHashMap(), pageContext);
                    }
                    if (jre.lang.JavaObject.compareTo(this.getCommand(), this.commonStrings.INSERT) == 0 || jre.lang.JavaObject.compareTo(this.getCommand(), SqlStrings.getInstance().INSERT_INTO) == 0) {
                        this.insert();
                    } else if (jre.lang.JavaObject.compareTo(this.getCommand(), commonStrings.DELETE) == 0) {
                        this.delete();
                    } else if (jre.lang.JavaObject.compareTo(this.getCommand(), commonStrings.UPDATE) == 0 || jre.lang.JavaObject.compareTo(this.getCommand(), SqlStrings.getInstance().UPDATE) == 0) {
                        this.update();
                    }
                    if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.BACKUP) == 0) {
                        var output : String = this.backup();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut().print(output + "<br />");
                        }
                        return SKIP_BODY;
                    } else if (jre.lang.JavaObject.compareTo(this.getCommand(), GLOBALS2.RESTORE) == 0) {
                        this.getPropertiesHashMap().put("current", this.getCurrent());
                        this.getPropertiesHashMap().put("total", this.getTotal());
                        var output : String = this.restore();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut().print(output + "<br />");
                        }
                        return SKIP_BODY;
                    } else if (jre.lang.JavaObject.compareTo(this.getCommand(), commonStrings.DROP) == 0) {
                        var output : String = this.drop();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut().print(output + "<br />");
                        }
                        return SKIP_BODY;
                    } else if (jre.lang.JavaObject.compareTo(this.getCommand(), commonStrings.CREATE) == 0) {
                        var output : String = this.create();
                        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGEXTRAOUTPUT)) {
                            this.pageContext.getOut().print(output + "<br />");
                        }
                        return SKIP_BODY;
                    } else if (jre.lang.JavaObject.compareTo(this.getCommand(), commonStrings.INSERT) == 0) {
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
            }
            return EVAL_BODY_INCLUDE;
        } catch (e : LicensingException) {
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return SKIP_BODY;
        } catch (e : haxe.Exception) {
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return SKIP_BODY;
        }
    }

}

