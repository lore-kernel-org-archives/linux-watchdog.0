Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893243;
	b=W+X6k6TVzq/MV+L7RPVlXslzLSL3uPIvr97flRZHnDZtduo/FzInPFi3p/i+mwTgHT71
	 CEm7404MOvyfb70Ln1sN+ROjGRKI8a1+P2q/XKyzBLgaB0AVwWDNmpp6c7MD16nyFobsY
	 093gqWle395aZkyymsdFLP+UMyWWJUy+e91seH0LMG3luU0KtwTOTedg4Uyv6vwNA0Wik
	 L749uJazTi9SdfV0qRWVwE2ROBMJrWU5z1eE13KL0XnmyGJQRoNxbHt/0gW8otTUU9dWT
	 icxRAGVdHWuHqApsbNNtSgMQbfNq3H3HmgqIOHqD5WUhuMldwwUvJb0C+Al+GGKqA0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893243;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AmXxKcmRl0/99KiGGZKFY4zsBJiHBQzLM56mEEafD7A=;
	b=rmPt9f04nVTCPhVgFy1tajsnxmCUykwRdU/bOPjBpBpEZlTO2O1Pq21xqK6OmmAYW4Fg
	 LWWdamqIYyC+1cJLHnljE+EkijihnVXGq8rteoYvOpz3Ab/F5Pnksin7qCxC5aXsOS8e8
	 lEcCJYM9nGxx2TGCFR2eSsXbICuQWJ7J+ZgjCfSsodyCx6Aetq4CCRiGwgHSc5aLcdVmi
	 invFFrKESPVEbRrvoA3qDFqGt6RvncoPYnpw4qLnsf41PzcWbNjKcgtmUMgfkjK5swCYT
	 gEj9309lzDi2rAqJxUCwJK+fkuXxKoUE86i8gWtRd1Um1rmzX19VbjleZj2wkdNFopA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDJ0LK89;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46DE606A31A;
	Thu, 10 Dec 2026 09:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YDJ0LK89
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15DFD1F00A04;
	Thu, 10 Dec 2026 09:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893243;
	bh=AmXxKcmRl0/99KiGGZKFY4zsBJiHBQzLM56mEEafD7A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YDJ0LK89otbfNXDj/C+898svmuR13Bctxmni+DuAykVvdfyU2s0mBubHAzWIwCv+x
	 lziWgLir5ayjWo8ZCv2iAxhotfPBzQuebhtuDfa6LkLX8hKWSR6xreanqcZrgmxEWI
	 3EqxC2TBufPlt5feqfQEzcCzbtXrS9TodDbqPIC/rOaH5eWr1ODnp9kGaI3WZg/ZZM
	 EGF5KPfHHBeiW9i2pGnVpKhVUevTPvyW1PI4K/BOCDdxy06+9VDuY1OVXs6xRicv/9
	 bDuatq+ULgFfWd+58LgCkLEqBN9auElKxwGv2BM0pvE1/6d6jHOe36UG6+52k7ccxQ
	 Evlp+3kkxmpPw==
Message-ID: <sashiko-outbox-260608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: add the MStar M7642 watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210085155.7-2-emfox@debian.org>
References: <20261210085155.7-1-emfox@debian.org>
 <20261210085155.7-2-emfox@debian.org>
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
Date: Thu, 10 Dec 2026 09:00:42 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] dt-bindings: watchdog: 4-cell reg in example fails
  dt_binding_check
- [Medium] dt-bindings: watchdog: additionalProperties: false blocks
  timeout-sec
- [Low] MAINTAINERS: adds nonexistent and misordered mstar_wdt.c in
  bindings patch
- [Low] dt-bindings: watchdog: missing clocks property for 12 MHz
  crystal input
- [Low] dt-bindings: watchdog: duplicates existing mstar,msc313e-wdt
  binding
--

commit 703d56a74db96c9cd68dff6c07940ec085a0d571
Author: Emfox Zhou <emfox@debian.org>

dt-bindings: watchdog: add the MStar M7642 watchdog

This commit adds a Devicetree binding schema for the MStar M7642 watchdog
and adds a driver entry to MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.y=
aml b/Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml
> new file mode 100644
> index 0000000000000..379defd165acf
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml
> @@ -0,0 +1,38 @@

[ ... ]

> +description: |
> +  The watchdog built into the MStar M7642 (MediaTek MT9652) TV SoC.  It =
runs
> +  off the 12 MHz crystal, the timeout is programmed as a 32-bit tick cou=
nt and
> +  the current count cannot be read back.
> +
> +allOf:
> +  - $ref: watchdog.yaml#
> +
> +properties:
> +  compatible:
> +    const: mstar,m7642-wdt

[Severity: Low]
Can this extend the existing mstar,msc313e-wdt.yaml binding instead of
adding a new schema?

The M7642 watchdog sits at the same 0x1f006000 RIU offset and, in commit
"watchdog: mstar: add the M7642 watchdog", uses the same register layout
and programming model as drivers/watchdog/msc313e_wdt.c.  Unless there is
a register-level incompatibility, adding mstar,m7642-wdt to
mstar,msc313e-wdt.yaml avoids duplicating both the binding and the driver.

> +
> +  reg:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg

[Severity: Low]
Should this binding include a clocks property for the 12 MHz crystal input?

The description notes that the counter runs off the 12 MHz crystal, and
mstar,msc313e-wdt.yaml models the same clock input with clocks: maxItems: 1.
Omitting clocks from the schema forces the driver to hardcode the frequency
and prevents describing a different crystal rate or gated clock later
without changing the DT ABI.

> +
> +additionalProperties: false

[Severity: Medium]
Does additionalProperties: false reject timeout-sec inherited from
watchdog.yaml#?

In dtschema, additionalProperties: false only allows keys listed locally in
properties, so any DTS node setting timeout-sec will fail make dtbs_check
even though commit "watchdog: mstar: add the M7642 watchdog" parses it via
watchdog_init_timeout().  Changing this to unevaluatedProperties: false
allows properties defined in referenced allOf schemas.

> +
> +examples:
> +  - |
> +    watchdog@1f006000 {
> +        compatible =3D "mstar,m7642-wdt";
> +        reg =3D <0x0 0x1f006000 0x0 0x40>;
> +    };

[Severity: Medium]
Does this 4-cell reg property fail make dt_binding_check?

Top-level binding examples default to #address-cells =3D <1> and
#size-cells =3D <1>, so reg =3D <0x0 0x1f006000 0x0 0x40> is parsed as two
entries starting at 0x0.  That violates reg: maxItems: 1 and triggers a
dtc simple-bus unit-address mismatch against @1f006000.

Either use a 1-cell reg =3D <0x1f006000 0x40> or wrap the node in a parent
bus node with #address-cells =3D <2> and #size-cells =3D <2>.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 2f49dfb82fa26..964739c08ede0 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -3336,6 +3336,7 @@ F:	drivers/clk/mstar/
>  F:	drivers/clocksource/timer-msc313e.c
>  F:	drivers/gpio/gpio-msc313.c
>  F:	drivers/rtc/rtc-msc313.c
> +F:	drivers/watchdog/mstar_wdt.c
>  F:	drivers/watchdog/msc313e_wdt.c
>  F:	include/dt-bindings/clock/mstar-*
>  F:	include/dt-bindings/gpio/msc313-gpio.h

[Severity: Low]
Does adding drivers/watchdog/mstar_wdt.c here break
scripts/get_maintainer.pl --self-test=3Dpatterns?

That file is not introduced until commit "watchdog: mstar: add the M7642
watchdog", so get_maintainer.pl warns that no file matches at this commit.
The entry is also out of alphabetical order ahead of msc313e_wdt.c, and
the newly added DT binding file is omitted from MAINTAINERS.

Moving the driver entry to the driver commit in alphabetical order and
adding the binding entry here would keep both commits self-contained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210085155.7-1-=
emfox@debian.org?part=3D1
