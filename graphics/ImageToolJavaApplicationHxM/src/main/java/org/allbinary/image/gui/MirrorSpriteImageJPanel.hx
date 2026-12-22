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
package org.allbinary.image.gui;

//import java.awt.Graphics;
//import java.awt.image.BufferedImage;
//import java.awt.image.RenderedImage;
import jre.io.File;
//import javax.imageio.ImageIO;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.media.image.BufferedImageUtil2;
import org.allbinary.media.image.ImageProcessorInput;
import org.allbinary.media.image.ImageProcessorInputCompositeInterface;
import org.allbinary.media.image.ImageStrings;
import org.allbinary.media.image.MirrorImageUtil;
import org.allbinary.string.CommonStrings;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.JButton;
//import javax.swing.JCheckBox;
//import javax.swing.JLabel;
//import javax.swing.JLayeredPane;
//import javax.swing.JPanel;
import org.jdesktop.layout.GroupLayout;
import org.jdesktop.layout.LayoutStyle;

@:allow(org.allbinary.image.gui) class MirrorSpriteImageJPanel extends JPanel implements ImageProcessorInputCompositeInterface {
    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private final imageStrings : ImageStrings;
    private var imageProcessorInput : ImageProcessorInput;
    private var result : BufferedImage = null;
    public function new(imageProcessorInput : ImageProcessorInput) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.imageStrings = ImageStrings.getInstance();
        this.logUtil.putF("Starting", this, this.commonStrings.CONSTRUCTOR);
        this.initComponents();
        this.imageProcessorInput = imageProcessorInput;
    }

    public function process() : Void {
        new MirrorSpriteImageJPanel_Anon_process_1(this).start();
    }

    private function initComponents() : Void {
        jLayeredPane1 = new JLayeredPane();
        this.jPanel1 = new MSIJP_Anon_initComponents_1_0xanvlk(this);
        this.jPanel2 = new JPanel();
        this.imageHeightIsFrameSizeJCheckBox = new JCheckBox();
        this.horizontalJCheckBox = new JCheckBox();
        this.verticleJCheckBox = new JCheckBox();
        this.writeOverOriginalJCheckBox = new JCheckBox();
        this.generateJButton = new JButton();
        this.jPanel3 = new JPanel();
        this.jLabel2 = new JLabel();
        var jPanel1Layout : GroupLayout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.LEADING).add(0, 507, Short.MAX_VALUE));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.LEADING).add(0, 230, Short.MAX_VALUE));
        this.imageHeightIsFrameSizeJCheckBox.setSelected(true);
        this.imageHeightIsFrameSizeJCheckBox.setText("Image Height Is Frame Size");
        this.imageHeightIsFrameSizeJCheckBox.setEnabled(false);
        this.imageHeightIsFrameSizeJCheckBox.addActionListener(new MSIJP_Anon_initComponents_2_1qftm2q(this));
        this.horizontalJCheckBox.setSelected(true);
        this.horizontalJCheckBox.setText("Horizontal");
        this.horizontalJCheckBox.setEnabled(false);
        this.verticleJCheckBox.setText("Verticle");
        this.verticleJCheckBox.setEnabled(false);
        this.writeOverOriginalJCheckBox.setText("Write Over Original");
        this.generateJButton.setText("Generate");
        this.generateJButton.addActionListener(new MSIJP_Anon_initComponents_3_15mutuc(this));
        var jPanel2Layout : GroupLayout = new GroupLayout(this.jPanel2);
        this.jPanel2.setLayout(jPanel2Layout);
        jPanel2Layout.setHorizontalGroup(jPanel2Layout.createParallelGroup(GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(verticleJCheckBox).addPreferredGap(LayoutStyle.UNRELATED).add(horizontalJCheckBox).addPreferredGap(LayoutStyle.RELATED).add(imageHeightIsFrameSizeJCheckBox).addPreferredGap(LayoutStyle.RELATED).add(writeOverOriginalJCheckBox).addPreferredGap(LayoutStyle.RELATED).add(generateJButton)));
        jPanel2Layout.setVerticalGroup(jPanel2Layout.createParallelGroup(GroupLayout.LEADING).add(jPanel2Layout.createSequentialGroup().add(jPanel2Layout.createParallelGroup(GroupLayout.BASELINE).add(imageHeightIsFrameSizeJCheckBox, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(horizontalJCheckBox).add(verticleJCheckBox).add(writeOverOriginalJCheckBox).add(generateJButton, GroupLayout.PREFERRED_SIZE, 25, GroupLayout.PREFERRED_SIZE)).addContainerGap()));
        this.jLabel2.setText("Results:");
        var jPanel3Layout : GroupLayout = new GroupLayout(this.jPanel3);
        this.jPanel3.setLayout(jPanel3Layout);
        jPanel3Layout.setHorizontalGroup(jPanel3Layout.createParallelGroup(GroupLayout.LEADING).add(jPanel3Layout.createSequentialGroup().add(jLabel2).addContainerGap(448, Short.MAX_VALUE)));
        jPanel3Layout.setVerticalGroup(jPanel3Layout.createParallelGroup(GroupLayout.LEADING).add(jLabel2));
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.LEADING).add(GroupLayout.TRAILING, layout.createSequentialGroup().addContainerGap().add(jPanel3, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addContainerGap()).add(jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add(layout.createSequentialGroup().add(jPanel2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.LEADING).add(layout.createSequentialGroup().add(jPanel2, GroupLayout.PREFERRED_SIZE, 25, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.RELATED).add(jPanel3, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.RELATED).add(jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
    }

    private function generateJButtonActionPerformed(evt : ActionEvent) : Void {
        this.process();
    }

    private function imageHeightIsFrameSizeJCheckBoxActionPerformed(evt : ActionEvent) : Void {
    }

    private var generateJButton : JButton = null;
    private var horizontalJCheckBox : JCheckBox = null;
    private var imageHeightIsFrameSizeJCheckBox : JCheckBox = null;
    private var jLabel2 : JLabel = null;
    private var jLayeredPane1 : JLayeredPane = null;
    private var jPanel1 : JPanel = null;
    private var jPanel2 : JPanel = null;
    private var jPanel3 : JPanel = null;
    private var verticleJCheckBox : JCheckBox = null;
    private var writeOverOriginalJCheckBox : JCheckBox = null;
    public function getImageProcessorInput() : ImageProcessorInput {
        return this.imageProcessorInput;
    }

    public function setImageProcessorInput(imageProcessorInput : ImageProcessorInput) : Void {
        this.imageProcessorInput = imageProcessorInput;
    }

}

