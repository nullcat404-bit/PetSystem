--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

export type RemoteSignal<T...> = {
	Connect: (self: RemoteSignal<T...>, callback: (T...) -> ()) -> (),
}

return require(ReplicatedStorage.Packages._Index["sleitnick_knit@1.7.0"].knit.KnitClient)
