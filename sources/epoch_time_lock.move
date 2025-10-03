module locked_stake::epoch_time_lock {
    use sui::object::{Self, UID};
    use sui::tx_context::TxContext;

    public struct EpochTimeLock has key, store {
        id: UID,
        epoch: u64,
    }

    public fun new(epoch: u64, ctx: &mut TxContext): EpochTimeLock {
        EpochTimeLock {
            id: object::new(ctx),
            epoch,
        }
    }

    public fun epoch(lock: &EpochTimeLock): u64 {
        lock.epoch
    }

    public fun destroy(lock: EpochTimeLock, _ctx: &TxContext) {
        let EpochTimeLock { id, epoch: _ } = lock;
        object::delete(id);
    }
}
