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


class CommandTag extends CustomTagSupport {
    public final tagStrings_CommandTag : TagStrings;
    private var command : String = null;
    public function new() {
        super();
        this.tagStrings_CommandTag = TagStrings.getInstance();
    }

    public function setCommand(command : String) : Void {
        this.command = command;
    }

    public function getCommand() : String {
        return this.command;
    }

}

