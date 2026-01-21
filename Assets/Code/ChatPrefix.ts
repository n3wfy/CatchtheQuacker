import { Airship } from "@Easy/Core/Shared/Airship";
import { Game } from "@Easy/Core/Shared/Game";
import { ColorUtil } from "@Easy/Core/Shared/Util/ColorUtil";

export default class ChatCustomization extends AirshipSingleton {
    private chatPrefixes = {
        dodoClan: {
            prefix: "[DODO]",
            color: Color.green
        },
        orgRole: {
            prefix: "",
            color: Color.red
        }
    };

    private prefixPlayers = [
        {
            uid: "FLdM5ZK1FiOPGSlmW8Sb8qX5fei2",
            prefixList: [
                this.chatPrefixes.orgRole
            ]
        },
        {
            uid: "4EMPhGojzjSifQZc7QHxYLes5If1",
            prefixList: [
                this.chatPrefixes.dodoClan
            ]
        }
    ];

    override Start(): void {
        if (Game.IsServer()) {
            Airship.Chat.onChatMessage.Connect((event) => {
                const sender = event.messager;
                
                for (let player of this.prefixPlayers) {
                    if (sender.userId !== player.uid) continue;

                    let newNametag = "";

                    for (let prefix of player.prefixList) {
                        if (prefix === this.chatPrefixes.orgRole && sender.orgRoleName) {
                            const orgRolePrefix = `[${sender.orgRoleName}]`
                            newNametag += `${ColorUtil.ColoredText(prefix.color, orgRolePrefix)} `;
                            continue;
                        };

                        newNametag += `${ColorUtil.ColoredText(prefix.color, prefix.prefix)} ` ;
                    };

                    newNametag += `${sender.username}: `;
                    event.nametag = newNametag;
                };
            });
        };
    };
};