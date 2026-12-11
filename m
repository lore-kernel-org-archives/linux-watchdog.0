Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001286;
	b=ljoNNoof+HSlmnIun2C6M3hPUCFH4WBfVTC1pGassYG16MVwGezoTIp2gZt3BZHhsbIR
	 /K/vr8E6eXnNfQ4cIO/o14bFfFk1x+r6ykQGh/fDx/YiihB3B+hY4cttzLrAjniVliCsH
	 b1quVe4Ff/pU3Byn+glyatW8ZEqgVQrAJEas6u5SdpUHk5pdvtHWZdtat8us1cRTGnX2o
	 EepGQCLudTt5SJKAaBZZfgikuvIrwMrPWlw6V0Vo2bDfQVxIv5e/plnRtHa8Y+73VgkiZ
	 Cba7OXLyR+VELq0YnxECWUMx7HX69IaowK41QMPjWlqMg1W0xCGYL0xCEVe6n2YDFHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6WkfoLsxzjsXgudeV1woRA2nistAPwvTt6jAUOrS024=;
	b=G/szk27piKZHeoEpGSBRRKjNyofgPyNSKKn/Dcp6714gRNcsUpV6Ju+46tBQmJzrWM5X
	 8nw9KeK2PLKxifxp/uS+5dKinz+RW6Bw9v2vLpsNwwqbSfwmcaCxTRH+XNpa+icBRpqoH
	 q0t71Nn2WOw8kf/a8y0Zo4FQlPoqh7lC4ASY4C7RqeLj8n91qaVX13zOJRoXKv9lDNcSZ
	 j9dbgy8wI4OcyVZGKVNa9zEc839AS0MLm9WG3cdgfFLGgQ+lPt/q3paGyPb2M8ePQfSWX
	 xqKqxstETyu0kP66PRsKv62qxpwxLFGz6eIHgCD0W8VLeJNGtVCAfe89I/qUaX3Uyvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dR5O+zbR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4824606A31A;
	Fri, 11 Dec 2026 15:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dR5O+zbR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0D61F01562;
	Fri, 11 Dec 2026 15:01:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797001286;
	bh=6WkfoLsxzjsXgudeV1woRA2nistAPwvTt6jAUOrS024=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dR5O+zbR95QeyoRJMkCxeKj7fFO+KjXED0mimv8Npf7JGxHv+RJ2Ad3KV+JL/sTo8
	 i5AaCywzMFvloQWinNnM2xa8PPwcZLvH5zF2xTz6ZJqn1uJH2/KgB68U4mwN5GSLtX
	 AZB6RkaaWveUwJcbLQ/LAIjlVwV2+nX7Th9hGXy7kxo7STg3rL/jvuQb5EE/6gktoN
	 byFxsCQgnOavcTHE7qAhVi1Hx77H9/0NvFaSP9F4T3qd6/zy5FzElcOxlMRqAFTYg1
	 yxj08bfiYh+/w6zlV7M+EE8RVQGHtUyvwNpMVWlUSJFKLQF+MtTwUuwW4LmDErCR7w
	 Cd5RmN/Wkp1sg==
Message-ID: <sashiko-outbox-263764@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: gpio: Describe enable GPIOs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anatoliy Oleinikov" <admin@wizle.tech>
Cc: linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-gpio-wdt-enable-gpios-v1-1-6b5ff55f5b0d@wizle.tech>
References: <20261211-gpio-wdt-enable-gpios-v1-0-6b5ff55f5b0d@wizle.tech>
 <20261211-gpio-wdt-enable-gpios-v1-1-6b5ff55f5b0d@wizle.tech>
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
Date: Fri, 11 Dec 2026 15:01:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: watchdog: enable-gpios maxItems: 2 conflicts
  with common schema
--

commit c4bcaa14c3f37a6fb8e284bf5cffa6df90181647
Author: Anatoliy Oleinikov <admin@wizle.tech>

dt-bindings: watchdog: gpio: Describe enable GPIOs

This commit adds the enable-gpios property allowing one or two entries to t=
he
linux,wdt-gpio devicetree binding.

> diff --git a/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.ya=
ml b/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
> index ae85f1b39206f..d5975e973ada6 100644
> --- a/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
> +++ b/Documentation/devicetree/bindings/watchdog/linux,wdt-gpio.yaml
> @@ -18,6 +18,13 @@ properties:
>      description: gpio connection to WDT reset pin
>      maxItems: 1
>
> +  enable-gpios:
> +    description:
> +      GPIOs that gate the reset output of the watchdog. It resets the sy=
stem
> +      only while all of them are asserted.
> +    minItems: 1
> +    maxItems: 2

[Severity: Medium]
Does setting maxItems: 2 on enable-gpios conflict with
Documentation/devicetree/bindings/gpio/gpio-consumer-common.yaml?

gpio-consumer-common.yaml sets select: true and unconditionally enforces
maxItems: 1 on enable-gpios, so any linux,wdt-gpio node with two entries wi=
ll
fail dtbs_check validation.

Adding a compatible-based allOf exception for linux,wdt-gpio in
gpio-consumer-common.yaml, like the reset-gpios exception for
mmc-pwrseq-simple, would allow two entries to validate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gpio-wdt-e=
nable-gpios-v1-0-6b5ff55f5b0d@wizle.tech?part=3D1
