module SimpleNFT::NFT {
    use std::signer;
    use std::string;

    /// Унікальний NFT
    struct Nft has key {
        id: u64,
        name: string::String,
        uri: string::String,
    }

    /// Ресурс для користувача, який містить його NFT
    struct Collection has key {
        nfts: vector<Nft>,
        next_id: u64,
    }

    /// Ініціалізувати пусту колекцію
    public entry fun init(account: &signer) {
        move_to(account, Collection { nfts: vector::empty<Nft>(), next_id: 0 });
    }

    /// Створити новий NFT у колекції
    public entry fun mint(account: &signer, name: string::String, uri: string::String) acquires Collection {
        let collection = borrow_global_mut<Collection>(signer::address_of(account));
        let id = collection.next_id;
        let nft = Nft { id, name, uri };
        vector::push_back(&mut collection.nfts, nft);
        collection.next_id = id + 1;
    }

    /// Отримати кількість NFT у колекції
    public fun count(account: &signer): u64 acquires Collection {
        let c = borrow_global<Collection>(signer::address_of(account));
        vector::length(&c.nfts)
    }

    /// Отримати дані конкретного NFT по індексу
    public fun get(account: &signer, index: u64): (u64, string::String, string::String) acquires Collection {
        let c = borrow_global<Collection>(signer::address_of(account));
        let nft = vector::borrow(&c.nfts, index);
        (nft.id, nft.name, nft.uri)
    }
}

