# Itération 370 — IDÉE ORIGINALE : opérateur adjoint U_T U_T*

## Hypothèse (mon idée)

Définir U_T : ℂ^ℕ → ℂ^ℕ par U_T |n⟩ = |T(n)⟩. C'est non-unitaire (image partielle).

Soit U_T* l'adjoint : ⟨n|U_T*|m⟩ = ⟨T(n)|m⟩ = δ_{T(n), m}, donc U_T* |n⟩ = Σ_{m : T(m)=n} |m⟩.

Calcul direct :
- U_T* U_T |n⟩ = U_T*|T(n)⟩ = Σ_{m : T(m)=T(n)} |m⟩. Contient |n| (n est préimage de T(n)) et possiblement plus.
- U_T U_T* |n⟩ = U_T (Σ_{m : T(m)=n} |m⟩) = (#préimages de n) · |n⟩. **Diagonal !**

## Spectre de U_T U_T*

Eigenvalues = #préimages de chaque n.
- n quelconque : 1 préimage minimum (2n).
- n ≡ 4 (mod 6) : 2 préimages (2n et (n-1)/3).
- Sinon : 1 préimage.

Donc spectre(U_T U_T*) = {1, 2}. Décomposition spectrale : ℂ^ℕ = V_1 ⊕ V_2 où V_2 = vect{|n⟩ : n ≡ 4 (mod 6)}.

## Information dynamique

U_T U_T* mesure la **redondance des préimages**. Pour Collatz, le fait que n=1 ait préimage 2 (et 0 préimages impaires non triviales) signifie 1 ∈ V_1.

Question : que dit le spectre de U_T* U_T (sur l'image) ?

U_T* U_T = P_image · I (où P_image projette sur image(T)). Image de T = pairs ∪ {3k+1 : k pair} = certains entiers. Eigenvalues : 0 ou 1.

## Bilan de cette idée

Joli formalisme adjoint, mais le spectre encode seulement la **structure locale** (#préimages mod 6). Ne contient pas d'information sur la **dynamique itérée**.

Pour avoir info dynamique, il faudrait étudier (U_T)^k (U_T*)^k = composition, qui devient non-trivial. Mais le spectre n'a aucune raison de borner les orbites.

ÉCHEC.

C'est l'**idée originale 1**. Continuons.
