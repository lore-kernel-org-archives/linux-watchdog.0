Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421163;
	b=Zz+6BexJq2Ksrevm7robCkjxBIuqNwMrIrnPaoQVQWjcyeQ7x97xWDOg8Rs6dEyrXFzg
	 lope38JhQ7zTrwRk2gZLAFtMTVorgoifTl2hmjck81dH8/E1grEQA73pTayhIazcmZJ+m
	 k59WSjQpfYG2j2qp0Y/OF73D9sRn4/BBHHuldPSZfqcxyKogLgoM90UwX4l769LsXMrLb
	 XRCwirxXdS7/ZQDlJfqva24wrY67+2R7lB/ZXqYGqlneBUfX80co09H/ybQ6ujt1kgsc+
	 b9p9vkLbwmyXI2+vuvXar3+HWeLPlshuWt6UpZlUeQjhHV9hzf8vbSVbH+4dlsFgh+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421163;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mPkEiN6r6TksuEn0mUfVMrFj3QkPfatqrJOAAqGOe/c=;
	b=ByPHQMpaFlpfRSKdtcsd4srfIreGaugvUgQDojkBEV0QWCUbQ2/r/7r8MPgkvP4oTxKo
	 7edIYYBXZ9WspqvVfRGGGHzHWoeDvLW6LKfjc/FO837z8TBT1tIlrUTXGxccjBuFw2LuT
	 A4s3H18ngfq1TDHiiFJevHTQ+iTO1GRJJ//tjHqof1K4aL1okAlLKZyfd/mhfTbev/mSB
	 EcR0tlbHvrWT6cOQABbSWQVR8bu6lZp2xCeDeXySDTXsR+wbrZL6et504g5AKUI5Z+y06
	 lSv+y9wuR9mclLUADDYbeSGk5rFzahesYsKAt/KAEvw9Bn9iwcp4jc6dTKsCNKRS2Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UO/jZzX2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA7A606A31D;
	Wed, 16 Dec 2026 11:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UO/jZzX2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E468C1F01562;
	Wed, 16 Dec 2026 11:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421163;
	bh=mPkEiN6r6TksuEn0mUfVMrFj3QkPfatqrJOAAqGOe/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UO/jZzX229F1aPHZfWo0HkSbrShoO59TgIZHJ5ZkKZCXSEn7s4PTOMWLSPIojc+x+
	 4yeDnhLCYafuouIhbijyzyLpaHFBObawhaVMVd/P9eJTf0jRf5oe1fpnsTlh/pgJKV
	 s1QpWjLESpAvj5pZmw5WPf7L2nRFsEZJvEVHzvSHlcVlYK1d1g5KLxIcVPwOPYmgL8
	 liAvKSgoiRWh8ms8Rj5gC7ToEaYFKMCYyjohgqlodqeo1fzHzInq4NJycoDkB/A2zr
	 5YRNS+O1ViXriC4EvCjbYV2BkLQEE77eX4t+39dqB01k7LeRRb64WtqHZGE54Z+Wx4
	 rmaEVtvKurfNA==
Message-ID: <sashiko-outbox-272914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car
 X5H support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216113109.5510-5-wsa+renesas@sang-engineering.com>
References: <20261216113109.5510-4-wsa+renesas@sang-engineering.com>
 <20261216113109.5510-5-wsa+renesas@sang-engineering.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:39:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: watchdog: missing else restoring minItems 2 for
  Gen3/Gen4
--

commit 34395491091b08606a8ae271b25abc5e3295eb84
Author: Wolfram Sang <wsa+renesas@sang-engineering.com>

dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H support

This commit adds R-Car X5H (r8a78000) and Gen5 family compatibles to the
Renesas WWDT binding, allowing a single interrupt and clock for Gen5
while requiring two resets.

> diff --git a/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3=
-wwdt.yaml b/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-w=
wdt.yaml
> index ffafe9a6d3f5c..8f0faec932e2e 100644
> --- a/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.y=
aml
> +++ b/Documentation/devicetree/bindings/watchdog/renesas,rcar-gen3-wwdt.y=
aml

[ ... ]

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

[ ... ]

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

[Severity: Low]
Should this conditional include an else branch restoring minItems: 2 for
interrupts, interrupt-names, clocks, and clock-names on Gen3 and Gen4?

With minItems: 1 at the top level and no else branch, Gen3 and Gen4 nodes
are no longer required to specify both interrupts and both clocks, so
incomplete nodes missing the error interrupt or bus clock would now pass
dtbs_check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216113109.5510=
-4-wsa+renesas@sang-engineering.com?part=3D1
