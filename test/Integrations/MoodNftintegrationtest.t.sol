//SPDX-License-Identifier: MIT


pragma solidity ^0.8.19;

import {Test, console} from "forge-std/Test.sol";
import {MoodNft} from "../../src/MoodNft.sol";
import {DeployMoodNft} from "../../script/DeployMoodNft.s.sol";

contract MoodNftintegrationTest is Test {
    MoodNft public moodnft;
    string public constant happySvgImageUri = "data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMjAwIiBoZWlnaHQ9IjIwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj4KICA8IS0tIEZhY2UgLS0+CiAgPGNpcmNsZSBjeD0iMTAwIiBjeT0iMTAwIiByPSI5MCIgZmlsbD0ieWVsbG93IiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjMiLz4KICA8IS0tIEV5ZXMgLS0+CiAgPGNpcmNsZSBjeD0iNjUiIGN5PSI3MCIgcj0iMTAiIGZpbGw9ImJsYWNrIi8+CiAgPGNpcmNsZSBjeD0iMTMwIiBjeT0iNzAiIHI9IjEwIiBmaWxsPSJibGFjayIvPgogIDwhLS0gU21pbGUgLS0+CiAgPHBhdGggZD0iTSA2MCAxMjAgQSA0MCA0MCAwIDAgMCAxNDAgMTIwIiBmaWxsPSJub25lIiBzdHJva2U9ImJsYWNrIiBzdHJva2Utd2lkdGg9IjUiIHN0cm9rZS1saW5lY2FwPSJyb3VuZCIvPgo8L3N2Zz4g";

    string public constant sadSvgImageUri = "data: image/svg+xml;base64, PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHdpZHRoPSIyNCIgaGVpZ2h0 PSIyNCIgdmlld0JveD0iMCAwIDI0IDI0IiBmaWxsPSJub25lIiBzdHJva2U9ImN1cnJlbnRDb2xv ciIKICAgIHN0cm9rZS13aWR0aD0iMiIgc3Ryb2tlLWxpbmVjYXA9InJvdW5kIiBzdHJva2UtbGlu ZWpvaW49InJvdW5kIj4KICAgIDxjaXJjbGUgY3g9IjEyIiBjeT0iMTIiIHI9IjEwIj48L2NpcmNs ZT4KICAgIDxwYXRoIGQ9Ik04IDE0czEuNSAyIDQgMiA0LTIgNC0yIj48L3BhdGg+CiAgICA8bGlu ZSB4MT0iOSIgeTE9IjkiIHgyPSI5LjAxIiB5Mj0iOSI+PC9saW5lPgogICAgPGxpbmUgeDE9IjE1 IiB5MT0iOSIgeDI9IjE1LjAxIiB5Mj0iOSI+PC9saW5lPgo8L3N2Zz4=";
    
    string public constant sadSvgUri = "data:application/json;base64,eyJuYW1lIjogIk1vb2RORlQiLCAiZGVzY3JpcHRpb24iOiAiQW4gTkZUIHRoYXQgcmVmbGVjdHMgdGhlIG1vb2Qgb2YgaXRzIG93bmVyIiwiYXR0cmlidXRlcyI6IFt7InRyYWl0X3R5cGUiOiAibW9vZGluZXNzIiwgInZhbHVlIjogMTAwfV0sImltYWdlIjogImRhdGE6aW1hZ2Uvc3ZnK3htbDtiYXNlNjQsUEhOMlp5QjRiV3h1Y3owaWFIUjBjRG92TDNkM2R5NTNNeTV2Y21jdk1qQXdNQzl6ZG1jaUlIZHBaSFJvUFNJeU5DSWdhR1ZwWjJoMFBTSXlOQ0lnZG1sbGQwSnZlRDBpTUNBd0lESTBJREkwSWlCbWFXeHNQU0p1YjI1bElpQnpkSEp2YTJVOUltTjFjbkpsYm5SRGIyeHZjaUlLSUNBZ0lITjBjbTlyWlMxM2FXUjBhRDBpTWlJZ2MzUnliMnRsTFd4cGJtVmpZWEE5SW5KdmRXNWtJaUJ6ZEhKdmEyVXRiR2x1WldwdmFXNDlJbkp2ZFc1a0lqNEtJQ0FnSUR4amFYSmpiR1VnWTNnOUlqRXlJaUJqZVQwaU1USWlJSEk5SWpFd0lqNDhMMk5wY21Oc1pUNEtJQ0FnSUR4d1lYUm9JR1E5SWswNElERTBjekV1TlNBeUlEUWdNaUEwTFRJZ05DMHlJajQ4TDNCaGRHZytDaUFnSUNBOGJHbHVaU0I0TVQwaU9TSWdlVEU5SWpraUlIZ3lQU0k1TGpBeElpQjVNajBpT1NJK1BDOXNhVzVsUGdvZ0lDQWdQR3hwYm1VZ2VERTlJakUxSWlCNU1UMGlPU0lnZURJOUlqRTFMakF4SWlCNU1qMGlPU0krUEM5c2FXNWxQZ284TDNOMlp6ND0ifQ==";
    
    string public constant happySvgUri = "data:application/json;base64,eyJuYW1lIjogIk1vb2RORlQiLCAiZGVzY3JpcHRpb24iOiAiQW4gTkZUIHRoYXQgcmVmbGVjdHMgdGhlIG1vb2Qgb2YgaXRzIG93bmVyIiwiYXR0cmlidXRlcyI6IFt7InRyYWl0X3R5cGUiOiAibW9vZGluZXNzIiwgInZhbHVlIjogMTAwfV0sImltYWdlIjogImRhdGE6aW1hZ2Uvc3ZnK3htbDtiYXNlNjQsUEhOMlp5QjNhV1IwYUQwaU1qQXdJaUJvWldsbmFIUTlJakl3TUNJZ2VHMXNibk05SW1oMGRIQTZMeTkzZDNjdWR6TXViM0puTHpJd01EQXZjM1puSWo0S0lDQThJUzB0SUVaaFkyVWdMUzArQ2lBZ1BHTnBjbU5zWlNCamVEMGlNVEF3SWlCamVUMGlNVEF3SWlCeVBTSTVNQ0lnWm1sc2JEMGllV1ZzYkc5M0lpQnpkSEp2YTJVOUltSnNZV05ySWlCemRISnZhMlV0ZDJsa2RHZzlJak1pTHo0S0lDQThJUzB0SUVWNVpYTWdMUzArQ2lBZ1BHTnBjbU5zWlNCamVEMGlOalVpSUdONVBTSTNNQ0lnY2owaU1UQWlJR1pwYkd3OUltSnNZV05ySWk4K0NpQWdQR05wY21Oc1pTQmplRDBpTVRNd0lpQmplVDBpTnpBaUlISTlJakV3SWlCbWFXeHNQU0ppYkdGamF5SXZQZ29nSUR3aExTMGdVMjFwYkdVZ0xTMCtDaUFnUEhCaGRHZ2daRDBpVFNBMk1DQXhNakFnUVNBME1DQTBNQ0F3SURBZ01DQXhOREFnTVRJd0lpQm1hV3hzUFNKdWIyNWxJaUJ6ZEhKdmEyVTlJbUpzWVdOcklpQnpkSEp2YTJVdGQybGtkR2c5SWpVaUlITjBjbTlyWlMxc2FXNWxZMkZ3UFNKeWIzVnVaQ0l2UGdvOEwzTjJaejRnIn0=";
    
    DeployMoodNft deployer;
    address public USER = makeAddr("USER");
    function setUp() public {
        deployer = new DeployMoodNft();
        moodnft = deployer.run();
    }

    function testViewTokenUriIntegration() public {
        vm.prank(USER);
        moodnft.mintNft();
        console.log(moodnft.tokenURI(0));
    }
    function testFlipMoodToSad() public {
        vm.prank(USER);
        moodnft.mintNft();

        vm.prank(USER);
        moodnft.flipMood(0);

        assertEq(keccak256(abi.encodePacked(moodnft.tokenURI(0))), keccak256(abi.encodePacked(happySvgUri)));

    }
}
