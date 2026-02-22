import { Airship } from "@Easy/Core/Shared/Airship";
import { Game } from "@Easy/Core/Shared/Game";
import { Bin } from "@Easy/Core/Shared/Util/Bin";
import { SetInterval } from "@Easy/Core/Shared/Util/Timer";

export default class VoidDeath extends AirshipBehaviour {
    @Tooltip("Characters that go below this height will be killed.")
    public deathYHeight = -10;

    public audio: AudioSource;

    private bin = new Bin();

    override Start(): void {
        if (Game.IsServer()) {
            this.bin.Add(
                SetInterval(0.3, () => {
                    this.CheckForVoid();
                }),
            );
        }
    }

    private CheckForVoid(): void {
        for (let character of Airship.Characters.GetCharacters()) {
            if (character.transform.position.y < this.deathYHeight) {
                Airship.Damage.InflictDamage( character.gameObject,math.huge);
                this.audio.Play();
            }
        }
    }

    protected OnDestroy(): void {
        this.bin.Clean();
    }
}