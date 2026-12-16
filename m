Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447061;
	b=NbgUVkWG4zXXQRkyEUJj8gJUwNdXd9/NTUzrorEM8V97SObFfPCwhRLGgCxjsghbDVak
	 l8mVdLbDaWauQ1GX4olM6k3CRomo4NhCfua2si5URcBesnv4i87pMefY/p0ctb0G+rh2p
	 jmo88d1/NtGqsYey4BQvSxsw5j+fYkZQtxk0pTHcwDxVXZm0sincW2FEq2UsgjjflwVAD
	 bSfFSgyWkZn0ZGgeaLBCKBd8i2KusRz4f5cuzgTZsev62LErOwoVqS3KOrr1vS1bz6p+Q
	 ubRueD3dAN8o78kSDx2DApnhc2flTQnEMLL9KNS4j/UM53fbUGzTce4Z8me2m/+faRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447061;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2/tW1QtKxwCsdiqK+bmKPBzAJRUGElP15RfzZIYCBRo=;
	b=MhZ9a/y15mK92OFUpAQtRrUGs6A2eLijWUOA+CtuiGWckw7mM0we3EZxKj8xNnIr+SFm
	 ka4s+fNEKqx5szlh28f2VHMhrLm1rVnhE1RnIAmtFrVTt6GdajnSvRRp3KiZG0G4cK+jm
	 dBcilHhsG1kKkVxqIyrtJlhyc/avfShdj6SAY6dWJTqJn4A8S++4IRUHtdbUEvPutTbeL
	 0jhnqoN92jPi27zGDuYr5Xeu+nDrzYjfEPvwsXr+s9iMYQbnP85NbAGqEMoTYI84PyDq7
	 KmwL3NbG7qGM5rWh6KfaAiVDYu9B0xGr/s4qzBSROBj/2mqq0riAPHyEdz/q3t4kTdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qhjg7JcB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30174606A31D;
	Wed, 16 Dec 2026 18:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qhjg7JcB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5461F00936;
	Wed, 16 Dec 2026 18:50:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447061;
	bh=2/tW1QtKxwCsdiqK+bmKPBzAJRUGElP15RfzZIYCBRo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qhjg7JcButkmnZr/GPsUFLZB5Rvj8bXZzb7aaiexff/6fhGB71Q426YqHVeJXHS+E
	 KZUdN9v3uyxT83OaFeWe87BNkIQk9dofRSR4PzNTMUaTt53FBLcY/0zzHNukjFQDT+
	 9IFe13p3r9UV8pmLJcf5hNVNPS+hcZEmlnUnGckeTZ6QSHfUy6xkigxEi+slQUl619
	 vP2ZE5n49RqPxkz9sJfq+oyt0FE27haTQry8Td5haAqAenCD+g4DsNjWMuJyo6MMUL
	 8Su2Em2XzTQROiyPToqCqHt3H3iWx5QlPqWARPjgCuMfk3Ws9pguIx5IoY3cMBMzZS
	 QNQOBZ4TbEhvw==
Date: Wed, 16 Dec 2026 18:50:56 +0000
From: Conor Dooley <conor@kernel.org>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: linux-renesas-soc@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-watchdog@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H
 support
Message-ID: <20261216-stable-armband-4ce0434a3c39@spud>
References: <20261216111528.5204-4-wsa+renesas@sang-engineering.com>
 <20261216111528.5204-5-wsa+renesas@sang-engineering.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="PEI00S+yBUTHgrm2"
Content-Disposition: inline
In-Reply-To: <20261216111528.5204-5-wsa+renesas@sang-engineering.com>

--PEI00S+yBUTHgrm2
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:15:29PM +0100, Wolfram Sang wrote:
> And with it, the family compatible for the Gen5 family. They use a
> second reset, so add description for it. It might be that we find out
> that older SoCs also have two resets actually, so those are not fixed to
> one reset max yet.
>=20
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> ---
>=20
> Changes since v2:
> * add a second reset for Gen5
> * drop tags because of substantial change
>=20
>  .../bindings/watchdog/renesas,wdt.yaml        | 29 ++++++++++++++++++-
>  1 file changed, 28 insertions(+), 1 deletion(-)
>=20
> diff --git a/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml =
b/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml
> index 7aebc5a5cf17..6051bf820a58 100644
> --- a/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml
> +++ b/Documentation/devicetree/bindings/watchdog/renesas,wdt.yaml
> @@ -51,6 +51,11 @@ properties:
>                - renesas,r8a779h0-wdt     # R-Car V4M
>            - const: renesas,rcar-gen4-wdt # R-Car Gen4
> =20
> +      - items:
> +          - enum:
> +              - renesas,r8a78000-wdt     # R-Car X5H
> +          - const: renesas,rcar-gen5-wdt # R-Car Gen5
> +
>    reg:
>      maxItems: 1
> =20
> @@ -64,7 +69,14 @@ properties:
>      maxItems: 1
> =20
>    resets:
> -    maxItems: 1
> +    minItems: 1
> +    maxItems: 2
> +
> +  reset-names:
> +    minItems: 1
> +    items:
> +      - const: cnt
> +      - const: bus
> =20
>    timeout-sec: true
> =20
> @@ -88,6 +100,21 @@ allOf:
>        required:
>          - resets
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - renesas,rcar-gen5-wdt
> +    then:
> +      properties:
> +        resets:
> +          minItems: 2
> +        reset-names:
> +          minItems: 2
> +      required:
> +        - reset-names

Same here, "else: properties: resets: maxItems: 1".

pw-bot: changes-requested

Thanks,
Conor.

> +
>  additionalProperties: false
> =20
>  examples:
> --=20
> 2.53.0
>=20

--PEI00S+yBUTHgrm2
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLdkAAKCRB4tDGHoIJi
0uzIAP95z+fx9wiAjGSvn0yKX43X2p3YcvRH2591yaf80uzSAgEA9oP4HQkVEzBl
3SqiY6M1jgi43y+/gjzgTKTB9zdVmQE=
=UbpH
-----END PGP SIGNATURE-----

--PEI00S+yBUTHgrm2--
