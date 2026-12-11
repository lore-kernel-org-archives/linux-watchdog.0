Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029457;
	b=hTg6Xtb1/LiUpfCzYhkd42TQlT02ZWj+2Lxu02H+bLu4GMBhTFz2qq4poNXWHMvWan8i
	 HdFjbEZah9nLt1BNBT5v2nrTiORWWyQyXiVwuMZ2Djb4CCMCwCgpkhnbNxvJtuU/tvH7P
	 6Bmtv1D4rIxyUbqvuHeaR20CVkc1036LEwirnNbw95mCNlRszW0yl+qB2KXPos3eYBoU+
	 g95qhCMkzmOLFRaQpTku2mICe4dBZJpbg0Y1+l1Bq8qu88atXGnr8gstx54k2nLiPbX1A
	 jUJNBWZAQYpUqzOZWIoDQ6XNDCIFzrZv/n//zF5k/RwN18D7Zhr29vHRAv+eZavnwxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bFhvVyz0BWsTC1lj7j9wy+gcoxfICMlLR7jRUGqV+SA=;
	b=Fsm8aC+abiHbwVyVIrI4rFRStXKJoMxvyCq4yq102SfeWC8rr37fAJ5iO2VTCs3s8lih
	 dm6pzNG4Z5rsb36IEBFhhKHS1UmbD0te1HwdPk8yuqyE7lH4fUKktn46oT70lQ8iu3squ
	 /jWx6LIlDnTRb4z4gLmVsuQCBChfQrAzkRu6N0BPcqEvnHpCKua9MByNQSZWJntlhKC1j
	 LpQL9UPYdKzpgBSic1jTTuiUp2lZxcmm4fzguXpXc4R1LQn8y4nTm45G8HJkFAM8NkI5t
	 h5RJcBCh8zFtb1ItotHYIrIirJZ0oJFx5rGPT8VfDqXqLd0ySJXfqIsCw41RG9ynuqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMheao38;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D939D606A31D;
	Fri, 11 Dec 2026 22:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMheao38
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5397F1F01563;
	Fri, 11 Dec 2026 22:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029457;
	bh=bFhvVyz0BWsTC1lj7j9wy+gcoxfICMlLR7jRUGqV+SA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gMheao38+AIaSmGNDQvM1cgQJ+SNKhWrCO6MbdwBR29mYsYgi8V651hpxYbuxMh+7
	 PnVitxvudvAEjTfKuCwt0OG5QAJm0v32MiWGcIUS7Is4JpmVuT0Ef1QW3GMDijznFe
	 WCbE0CkqHkLaRPzFOnzD791IIdSV+SsBZCiIKxdd6uv3/8BwTaNtO01Kv6CuJUbn5/
	 /Sl2+gXSBjZRqSJYiAAgpPL5iueseoNySQUPIqNetLwt5q/QnYpFQpXiw/eGbw13gb
	 VfVokJdQ7t7C71zoIoEj6HD4OlJU+WzZROW/YNky7xuI1qG9ypAyvcffWx2DKgM0QK
	 e3xQcCIKD3nPw==
Message-ID: <sashiko-outbox-264702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] dt-bindings: watchdog:
 hisilicon,hi3798cv200-wdt: Add HiSilicon STB watchdog
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Yang" <mmyangfl@gmail.com>, linux-watchdog@vger.kernel.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211223853.1543818-2-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
 <20261211223853.1543818-2-mmyangfl@gmail.com>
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
Date: Fri, 11 Dec 2026 22:50:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: watchdog: unnecessary clock-frequency and optional
  clocks
--

commit 535c7e4ac2aaaf44c8c42a57fbae3a618947ede5
Author: David Yang <mmyangfl@gmail.com>

dt-bindings: watchdog: hisilicon,hi3798cv200-wdt: Add HiSilicon STB watchdog

This commit adds the Device Tree binding schema for the watchdog
controller on HiSilicon STB SoCs.

> diff --git a/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798c=
v200-wdt.yaml b/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798=
cv200-wdt.yaml
> new file mode 100644
> index 0000000000000..189eeeff9328e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wd=
t.yaml
> @@ -0,0 +1,52 @@

[ ... ]

> +  clocks:
> +    maxItems: 1
> +
> +  clock-frequency:
> +    description: Frequency of clock in Hz
> +
> +  interrupts:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg

[Severity: Low]
Should clock-frequency be dropped here and clocks made required?

Hi3798CV200 already exposes its 24 MHz oscillator clock (HISTB_OSC_CLK)
through the CRG clock controller, as shown in the example below, and new
DT bindings are expected to describe peripheral input clocks via clocks
rather than adding the legacy clock-frequency property.

Leaving both clocks and clock-frequency optional without mutual exclusion,
precedence rules, or a documented default rate also leaves the binding ABI
underspecified for hardware that always has a clock input.  If
clock-frequency is needed for a specific reason, it should be constrained
against clocks with the precedence or default rate documented.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211223853.1543=
818-1-mmyangfl@gmail.com?part=3D1
