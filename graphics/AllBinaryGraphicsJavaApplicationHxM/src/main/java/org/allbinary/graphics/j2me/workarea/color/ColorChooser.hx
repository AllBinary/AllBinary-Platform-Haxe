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
package org.allbinary.graphics.j2me.workarea.color;

//import java.awt.BorderLayout;
//import javax.swing.JColorChooser;
//import javax.swing.JPanel;

class ColorChooser extends JPanel {
    public function new() {
        super();
        this.initComponents();
    }

    private function initComponents() : Void {
        this.jColorChooser1 = new JColorChooser();
        setLayout(new BorderLayout());
        add(this.jColorChooser1, BorderLayout.CENTER);
    }

    private var jColorChooser1 : JColorChooser = null;
}

