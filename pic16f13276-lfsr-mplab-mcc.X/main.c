 /*
 * MAIN Generated Driver File
 * 
 * @file main.c
 * 
 * @defgroup main MAIN
 * 
 * @brief This is the generated driver implementation file for the MAIN driver.
 *
 * @version MAIN Driver Version 1.0.2
 *
 * @version Package Version: 3.1.2
*/

/*
© [2026] Microchip Technology Inc. and its subsidiaries.

    Subject to your compliance with these terms, you may use Microchip 
    software and any derivatives exclusively with Microchip products. 
    You are responsible for complying with 3rd party license terms  
    applicable to your use of 3rd party software (including open source  
    software) that may accompany Microchip software. SOFTWARE IS ?AS IS.? 
    NO WARRANTIES, WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS 
    SOFTWARE, INCLUDING ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT,  
    MERCHANTABILITY, OR FITNESS FOR A PARTICULAR PURPOSE. IN NO EVENT 
    WILL MICROCHIP BE LIABLE FOR ANY INDIRECT, SPECIAL, PUNITIVE, 
    INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE, COST OR EXPENSE OF ANY 
    KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED, EVEN IF 
    MICROCHIP HAS BEEN ADVISED OF THE POSSIBILITY OR THE DAMAGES ARE 
    FORESEEABLE. TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP?S 
    TOTAL LIABILITY ON ALL CLAIMS RELATED TO THE SOFTWARE WILL NOT 
    EXCEED AMOUNT OF FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR 
    THIS SOFTWARE.
*/
#include "mcc_generated_files/system/system.h"

/*
    Main application
*/

typedef enum
{
    LFSR_8_BIT,
    LFSR_12_BIT,
    LFSR_16_BIT,           
} lfsr_t;

#define LFSR_SIZE       LFSR_8_BIT

int main(void)
{
    SYSTEM_Initialize();

    // If using interrupts in PIC18 High/Low Priority Mode you need to enable the Global High and Low Interrupts 
    // If using interrupts in PIC Mid-Range Compatibility Mode you need to enable the Global and Peripheral Interrupts 
    // Use the following macros to: 

    // Enable the Global Interrupts 
    //INTERRUPT_GlobalInterruptEnable(); 

    // Disable the Global Interrupts 
    //INTERRUPT_GlobalInterruptDisable(); 

    // Enable the Peripheral Interrupts 
    //INTERRUPT_PeripheralInterruptEnable(); 

    // Disable the Peripheral Interrupts 
    //INTERRUPT_PeripheralInterruptDisable();
    printf("\n\rPseudo-random number generator using 8-bit LFSR example\n\r");

    SPI1_Open(CLIENT_CONFIG);
    uint16_t data = SSP1CON3;
    uint16_t addr = (uint16_t)(&SSP1CON3);
    printf("\n\rSPI SSP1CON3 0x%X - %d \n\r",addr , data);
    
    
    data = TX1STA;
    addr = (uint16_t)(&TX1STA);
    
    printf("\n\rEUSART TX1STA 0x%x - %d test \n\r", addr, data);
   __delay_ms(100);
    CLBSWINLbits.CLBSWIN0 = 1;
    __delay_ms(10);
    CLBSWINLbits.CLBSWIN0 = 0;
    __delay_ms(10);
    uint8_t buffer[2];
    while(1)
    {  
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
}