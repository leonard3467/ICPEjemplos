import TokenFungible "TokenFungible";
import NFT "NFT";

persistent actor class Banco() = this {
  transient let token = TokenFungible.TokenFungible();
  transient let nft = NFT.NFT();

  public shared func crearTokens(para: Text, cantidad: Nat): async () {
    token.mint(para, cantidad);
  };

  public query func verSaldoToken(para: Text): async Nat {
    token.balanceOf(para)
  };

  public shared func transferirTokens(de: Text, a: Text, cantidad: Nat): async Bool {
    token.transferir(de, a, cantidad)
  };

  public shared func mintearNFT(para: Text): async Nat {
    nft.mint(para)
  };

  public query func duenioNFT(id: Nat): async ?Text {
    nft.duenioDe(id)
  };

  public shared func transferirNFT(id: Nat, nuevoDuenio: Text): async Bool {
    nft.transferir(id, nuevoDuenio)
  };
};
