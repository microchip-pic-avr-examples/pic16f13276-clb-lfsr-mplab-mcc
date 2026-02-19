<!-- Please do not change this html logo with link -->

<a target="_blank" href="https://www.microchip.com/" id="top-of-page">
   <picture>
      <source media="(prefers-color-scheme: light)" srcset="images/mchp_logo_light.png" width="350">
      <source media="(prefers-color-scheme: dark)" srcset="images/mchp_logo_dark.png" width="350">
      <img alt="Microchip Technologies Inc." src="https://www.microchip.com/content/experience-fragments/mchp/en_us/site/header/master/_jcr_content/root/responsivegrid/header/logo.coreimg.100.300.png/1605828081463/microchip.png">
   </picture>
</a>

# Pseudo-Random Number Generator Based on CLB Using the PIC16F13276 Microcontroller With MCC Melody

The repository contains the Pseudo-Random Number Generator (PRNG), an MPLAB® X project which uses Core Independent Peripherals (CIPs) by following the interaction between the Custom Logic Block (CLB), Serial Peripheral Interface (SPI) and Universal Asynchronous Receiver-Transmitter (UART) peripherals.

The CLB peripheral is a collection of logic elements that can be programmed to perform a wide variety of digital logic functions. The logic function may be completely combinatorial, sequential, or a combination of the two, enabling users to incorporate hardware-based custom logic into their applications.

A Pseudo-Random Number Generator (PRNG) produces sequences of numbers that mimic randomness, making it essential for encryption, gaming, simulations, and other embedded applications. PRNGs are efficient, repeatable, and ideal for hardware-constrained environments. This example demonstrates a PRNG using the Configurable Logic Block (CLB) and Serial Peripheral Interface (SPI) peripheral, with the SPI acting as a shift register and the CLB generating the Linear Feedback Shift Register (LFSR) tap feedback and control signals. This hardware-based approach enables continuous, efficient pseudo-random number generation without burdening the CPU.

## Related Documentation

More details and code examples on the PIC16F13276 can be found at the following links:

- [PIC16F13276 Product Page](https://www.microchip.com/en-us/product/PIC16F13276?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_MMTCha_PIC16F13276&utm_content=pic16f13276-biphase-encoder-mplab-mcc&utm_bu=MCU08)
- [PIC16F13276 Code Examples on Discover](https://mplab-discover.microchip.com/v2?dsl=PIC16F13276)
- [PIC16F13276 Code Examples on GitHub](https://github.com/microchip-pic-avr-examples/?q=PIC16F13276)

## Software Used

- [MPLAB® X IDE v6.30 or newer](https://www.microchip.com/en-us/tools-resources/develop/mplab-x-ide?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_MMTCha_PIC16F13276&utm_content=pic16f13276-biphase-encoder-mplab-mcc&utm_bu=MCU08) or [MPLAB® Tools for VS Code®](https://www.microchip.com/en-us/tools-resources/develop/mplab-tools-vs-code?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_PIC16F13276&utm_content=pic16f13276-biphase-encoder-mplab-mcc-github&utm_bu=MCU08)
- [MPLAB® XC8 v3.10 or newer](https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_MMTCha_PIC16F13276&utm_content=pic16f13145-biphase-encoder-mplab-mcc&utm_bu=MCU08)
- [PIC16F1xxxx_DFP v1.29.444 or newer](https://packs.download.microchip.com/)

## Hardware Used

- The [PIC16F13276 Curiosity Nano Development board](https://www.microchip.com/en-us/development-tool/EV18Z11A?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_MMTCha_PIC16F13276&utm_content=pic16f13276-biphase-encoder-mplab-mcc&utm_bu=MCU08) is used as a test platform:
  <br><img src="images/pic16f13276-cnano.png" width="600">

## Operation

To program the Curiosity Nano board with this MPLAB X project, follow the steps provided in the [How to Program the Curiosity Nano Board](#how-to-program-the-curiosity-nano-board) chapter.<br><br>

## Concept

This project is an implementation of a PRNG by following the interaction between CLB, SPI and UART peripherals. The data is composed using the circuit in the CLB peripheral and its size depends on the size of the LFSR, that can have 8 bits, 12 bits or 16 bits, and it can be changed from `MODULES` in `CLB Synthesizer Library`. The CLB circuit is captured in the figure below:

<br><img src="images/clb_prng_circuit.png" width="1000">

If the LFSR size is changed in `CLB Synthesizer Library` it must be modified in the `C` code as well. In `main.c` file `LFSR_SIZE` must be set to the according size.

<br><img src="images/clb_lfsr_size.png" width="400">

The PRNG successfully generates pseudo-random numbers, verified by the outputs on the SPI pins (SS, SDI, and SCK) and observed over Universal Asynchronous Receiver Transmitter (UART). The numbers are read using MCC-generated SPI driver APIs when triggered by the on-board switch press, demonstrating consistent and reliable pseudo-random behavior. For users employing custom Application Programming Interfaces (APIs) or direct register access, the process can be adapted accordingly.

The following code snippet demonstrates the process, showing how the SPI module is initialized and how data is read. This is further illustrated in the [demo section](#demo), displaying the pseudo-random numbers captured during testing.

```c
        if (SW0_GetValue()== 0)
        {   
            if (CLBSWINLbits.CLBSWIN1 == 0) 
            {
                printf("\n\rRead:");
                //Clear the SPI buffer before to start:
                if (SPI1_IsRxReady() == true) SPI1_ByteRead();
                CLBSWINLbits.CLBSWIN1 = 1;
            }

            if ((SPI1_IsRxReady() == true))
            {
                uint16_t tmp = 0;
                switch(LFSR_SIZE)
                {
                    case LFSR_8_BIT:  tmp = (uint16_t)SPI1_ByteRead();                                                      break;
                    case LFSR_12_BIT: SPI1_BufferRead(buffer, 2); tmp = (((uint16_t)buffer[0] << 8) | buffer[1]) & 0xFFF;   break;
                    case LFSR_16_BIT: SPI1_BufferRead(buffer, 2); tmp = (((uint16_t)buffer[0] << 8) | buffer[1]) & 0xFFFF;  break;
                    default:                                                                                                break;
                }
                printf(" %u", tmp);      
            }
        }
        else
        {
            if (CLBSWINLbits.CLBSWIN1 == 1) 
            {
                CLBSWINLbits.CLBSWIN1 = 0;
                __delay_ms(1);
            }
        }
    }   
```

## Setup

The following peripheral and clock configurations are set up using the MPLAB Code Configurator (MCC) Melody for the PIC16F13276:

1. Clock Control:
   - Clock Source: HFINTOSC
   - HF Internal Clock: 32_MHz
   - Clock Divider: 1
  <br><img src="images/mcc_clock_control.png" width="400">

2. Interrupt Manager:
   - Enable Single ISR Execution per entry: Enabled 
  <br><img src="images/mcc_interrupt_manager.png" width="400">
 
3. MSSP1 (SPI):
   - Serial Protocol: SPI
   - Mode: Client
   - SPI Mode: SPI Mode 1
  <br><img src="images/mcc_spi.png" width="400">
  <br><img src="images/mcc_mssp.png" width="400">

4. CLB Synthesizer Library:
   - Clock Divider: Divide clock source by 4
   - Clock Selection: HFINTOSC
  <br><img src="images/mcc_clb_synthesizer.png" width="400">

5. CLB1:
   - Enable CLB: Enabled
  <br><img src="images/mcc_clb.png" width="400">

6. UART2:
   - Requested Baudrate: 230400
   - Data Size: 8
   - Interrupt Driven: Disabled
   - Redirect Printf to UART: Enabled
  <br><img src="images/mcc_uart2.png" width="400">

7. EUSART2:
   - Receive Enable: Enabled
   - Serial Port Enable: Enabled
   - Transmit Enable: Enabled
  <br><img src="images/mcc_eusart2.png" width="400">

8. Pin Grid View and Pins:
    - EUSART2 TX2: RD6 (Data from terminal)
    - SW0: RE1 (Push button)
    - CLBPPSOUT0: RC0 (SPI MOSI)
    - CLBPPSOUT1: RC1 (SPI SCK)
    - CLBPPSOUT3: RA5 (SPI SS)
    - SCI1: RC0 (SPI MOSI)
    - SDK1: RC1 (SPI SCK)
    - SS1: RA5 (SPI SS)
  <br><img src="images/mcc_pin_grid_view.png" width="600">
  <br><img src="images/mcc_pins.png" width="600">

## Demo

After programming the board, the ```\r\n\rPseudo-random number generator using 8-bit LFSR example\n``` message is transmitted via the RD6 pin (UART2 TX). Also, the adresses and values of `SPI1CON3` and `TX1STA` registers are transmitted via UART, and can be visualized in a serial terminal, configured for `230400` baud-rate and `8N1` protocol.

When 'SW0' is pressed, the sequence of random numbers begins to appear on the serial terminal.

<br><img src="images/demo_2.png">

It can be observed that the sequence is generated as long as `Sw0` is pressed:
<br><img src="images/demo_3.png">

## Summary

This example demonstrates the capabilities of the CLB, a CIP that can produce sequences of numbers that mimic randomness and display them using the SPI and UART modules.

## How to Program the Curiosity Nano Board

This chapter demonstrates how to use the MPLAB X IDE to program a PIC® device with an `Example_Project.X`. This is applicable to other projects, too.

1.  Connect the board to the PC.

2.  Open the `Example_Project.X` project in MPLAB X IDE.

3.  Set the `Example_Project.X` project as main project.
    <br>Right click the project in the **Projects** tab and click **Set as Main Project**.
    <br><img src="images/Program_Set_as_Main_Project.png" width="600">

4.  Clean and build the `Example_Project.X` project.
    <br>Right click the `Example_Project.X` project and select **Clean and Build**.
    <br><img src="images/Program_Clean_and_Build.png" width="600">

5.  Select **PICxxxxx Curiosity Nano** in the Connected Hardware Tool section of the project settings:
    <br>Right click the project and click **Properties**.
    <br>Click the arrow under the Connected Hardware Tool.
    <br>Select **PICxxxxx Curiosity Nano** (click the SN), click **Apply** and then click **OK**:
    <br><img src="images/Program_Tool_Selection.png" width="600">

6.  Program the project to the board.
    <br>Right click the project and click **Make and Program Device**.
    <br><img src="images/Program_Make_and_Program_Device.png" width="600">

<br>

---

## Menu

- [Back to Top](#pseudo-random-number-generator-based-on-clb-using-the-pic16f13276-microcontroller-with-mcc-melody)
- [Back to Related Documentation](#related-documentation)
- [Back to Software Used](#software-used)
- [Back to Hardware Used](#hardware-used)
- [Back to Operation](#operation)
- [Back to Concept](#concept)
- [Back to Setup](#setup)
- [Back to Demo](#demo)
- [Back to Summary](#summary)
- [Back to How to Program the Curiosity Nano Board](#how-to-program-the-curiosity-nano-board)
