Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446966;
	b=pCaqhJZ2eUZGlhg8ZdPIZb+7KbDNlVSanDipGP/aHAu3H3NDu0SIcH0OIe/B8Dlh/Dfy
	 uX+DlHhCKa4z4UF0PipwqYQY1SV8EfPl97VBRdmfKHAHJc9tHi6QKHNyHGgmqgR5ORl2T
	 QnIR55WqG/MSUDJDov4QeB+0L3KcFX0Z6HukxSqDfwb16RNOjgr7szDyoSr+2qtMgZ1A+
	 hz9LWVZ1EoCCoY4AWXYLZpUSGtZ2JLwHqsyM7bONHicZFMXYuHJRBdQUGB/gbpL/l+DCl
	 YcCW6yJcKRMKUQs7uDGKxbifUSQbLYSUKjBIb3fxHYva204IZKiKcWLupFYw596SMIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446966;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DSEj1Uu/XhSl2Iyel2BJf0qhFijvwoaKKFiIDPlL1bk=;
	b=QC7BEMefpkDyif6H5x0tO3bQMOc1rKQhu+OHHQNz+ODYJmkUT3dDzjQiX00Mi38QWPpE
	 bvbHQrtYWaR6KpCFna2wMQX9JJOJQk0jX0LtrkM2EgY9fxCrgD10HieoCvXG0ATiud8Rz
	 7VfqwHVCPPWMODT9eNl3rRcHLNdT1KXzyz7Fx7F/o2MOxx7YTYWEls+IiCMpoeTq7KdTh
	 f+yIUkYglmfUCY2GA1lqdgtMzkkwFeMCYRuLRsnnm7XVlwts37M4bVSydAuTbIPa2BwRW
	 s/zUbybRr65aQdUY/pFFbKHzZOBOwIKNhAVfwX8y7qcR8SA7SmjSwszr+Ewf4nmidTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lrNyEy/a";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CE8606A31D;
	Wed, 16 Dec 2026 18:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrNyEy/a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2143B1F00936;
	Wed, 16 Dec 2026 18:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797446966;
	bh=DSEj1Uu/XhSl2Iyel2BJf0qhFijvwoaKKFiIDPlL1bk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lrNyEy/a8rNgLDuKlWcDKPqZayzSxDeaVdkmeXW4IxS1vGBCTIXN3m6Xphd6v8x4u
	 jcgP/3yKYnFrr7yjoHMO7KRsyOT/kMMQnZ3kD6fX19x7mWICm9+qrlKlPzEn9V/MHA
	 LPvGNEzkLPUedwR56V9TRgiIEv2sD4nUtThueGk6WmMZVt6AJ7UMJ2fx02vsZ6JAgB
	 28igP8/KFhkhiOzWcc0ByKRJbWImazR/MR9YYY2unDtAvrV+1js+VZkiWCQiHvWt1Z
	 lnGaeWFspPWW4kVCUHml5kqChlZRKhtmiAlZt6hr4HlMfomeXjal0EOF2iGih7k/zW
	 jEzzIWzbJJLjA==
Date: Wed, 16 Dec 2026 18:49:21 +0000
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
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H
 support
Message-ID: <20261216-district-excavate-a2095f481c47@spud>
References: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
 <20261216113109.5510-5-wsa+renesas@sang-engineering.com>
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
	protocol="application/pgp-signature"; boundary="YR/70E4YvVQJbAgm"
Content-Disposition: inline
In-Reply-To: <20261216113109.5510-5-wsa+renesas@sang-engineering.com>

--YR/70E4YvVQJbAgm
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:31:11PM +0100, Wolfram Sang wrote:
> And with it, the family compatible for the Gen5 family. This instance
> utilizes 2 resets, but only 1 interrupt and clock.
>=20
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> ---
>  .../watchdog/renesas,rcar-gen3-wwdt.yaml      | 27 +++++++++++++++++++
>  1 file changed, 27 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3=
-wwdt.yaml b/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-w=
wdt.yaml
> index ffafe9a6d3f5..8f0faec932e2 100644
> --- a/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.y=
aml
> +++ b/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.y=
aml
> @@ -26,25 +26,34 @@ properties:
>                - renesas,r8a779h0-wwdt  # R-Car V4M
>            - const: renesas,rcar-gen4-wwdt
> =20
> +      - items:
> +          - enum:
> +              - renesas,r8a78000-wwdt  # R-Car X5H
> +          - const: renesas,rcar-gen5-wwdt
> +
>    reg:
>      maxItems: 1
> =20
>    interrupts:
> +    minItems: 1
>      items:
>        - description: Pretimeout, 75% of overflow reached
>        - description: Error occurred
> =20
>    interrupt-names:
> +    minItems: 1
>      items:
>        - const: pretimeout
>        - const: error
> =20
>    clocks:
> +    minItems: 1
>      items:
>        - description: Counting clock
>        - description: Bus clock
> =20
>    clock-names:
> +    minItems: 1
>      items:
>        - const: cnt
>        - const: bus
> @@ -83,6 +92,7 @@ allOf:
>              enum:
>                - renesas,r8a779a0-wwdt
>                - renesas,r8a779f0-wwdt
> +              - renesas,rcar-gen5-wwdt
>      then:
>        properties:
>          resets:
> @@ -90,6 +100,23 @@ allOf:
>          reset-names:
>            minItems: 2
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - renesas,rcar-gen5-wwdt
> +    then:
> +      properties:
> +        interrupts:
> +          maxItems: 1
> +        interrupt-names:
> +          maxItems: 1
> +        clocks:
> +          maxItems: 1
> +        clock-names:
> +          maxItems: 1

else:
 properties:
  interrupts:
    minItems: 2
etc etc etc for the other things you've lowered the minimum for.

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

--YR/70E4YvVQJbAgm
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayLdMQAKCRB4tDGHoIJi
0hZ2AQDetiVwKu8S+6MvMcUEpt6tD5IOknaNnbXZW4lg6NRgiwD/YVS+Y6JHVkKS
ZUiFahsggSlMx+ZA2d8KVdupAls4OgI=
=xKJf
-----END PGP SIGNATURE-----

--YR/70E4YvVQJbAgm--
