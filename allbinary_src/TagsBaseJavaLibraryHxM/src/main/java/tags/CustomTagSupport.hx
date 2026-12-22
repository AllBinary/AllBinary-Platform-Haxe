/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

//import javax.servlet.jsp.tagext.TagSupport;
import org.allbinary.string.CommonStrings;

class CustomTagSupport extends TagSupport {
    public final commonStrings : CommonStrings;
    public final tagStrings : TagStrings;
    public function new() {
        super();
        this.commonStrings = CommonStrings.getInstance();
        this.tagStrings = TagStrings.getInstance();
    }
}

