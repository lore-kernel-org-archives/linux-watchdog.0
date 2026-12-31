Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713735;
	b=Gq8YldlKlB+MskrLmD/4XsXMCZsAqe3EamHhUIKUHSGUbqJPyP5XEjIUwDqdi4SWQhCc
	 lDfa1qCBa0P7XRfamKPyJ7VIpOSu5pt1A/PhEHkmWX0zuDz4wi1UtktPkVssIVkFQpnUR
	 Hun0UhjpZNnio73T43quUyON2yIRF6/I3aYpjYF6FXcyTNt/cny11pJ2Sa/BCnBIxiglc
	 2KMF6RlabkJ8zG0nUe+4dDFp80YAYvsYHO7ofNDW8z0ikH0Qs/hOWnB8jZMJgoBbet5jX
	 ghJKyBhaYguqXuFhYD/atTtqZ3Y3XUEVgKtGdjbKHrELslak9jl6w0S39SBhQDEsP2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713735;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5u8Qbjt4AnB2SXoGGbvTKwCzUc2LKFCujn6cwN1tIU8=;
	b=I7WYBOfJbo7PTyVTVHeSjiZMQyU2K8YKZPjqIPqBbokdr/RQbtb+BQz3j2OMsAkEOXOX
	 A4fieBrd3jCGwtCtxTOUfbb+aMpWtraWdJP5eBYDWm6ccxkvprbcoIp4RQ9JCs2CK6oEt
	 dSrTUWEuix5TwzUHwDabJcfnGQGByq5p+HVnpzw8/e8OxzBy2tY3rQCeYlge36VAjzlIN
	 CbWgwdNDhXrzDQbsjQOA4kHiASF9Uhx1GvlX3ht1Hm2GuTjcgBb4ZKblkLrm73n1skVLl
	 ZfED8PjYxuHqQsOWea790eGOT/N1d+ik40v4PFTWioa5FyBzsjG0LrWq3Jv6mFARH7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVmAQiMf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52071606A683;
	Thu, 31 Dec 2026 10:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVmAQiMf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 637971F000DA;
	Thu, 31 Dec 2026 10:42:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798713734;
	bh=5u8Qbjt4AnB2SXoGGbvTKwCzUc2LKFCujn6cwN1tIU8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UVmAQiMfMuvVgObaK0Tg5DgDfNZyRa3KGWk1vGp49GJ0lPniT2oomNz5jE70erf1x
	 w6HJiHLXdfvcBvmgtp0LkzKpdURbgchIqEa5pun8xd5/+F5FZhLSLQ4hUT0XYED4uv
	 EQc+2Qv/12+KaiG1xA0GdSYsRaEBTpBRmDDfZrsY5PIbe0celLWGEU89e2HBPjWI98
	 dCDw4e3v0d5v6o/7Xp60mkORCtSRZy6QVQoLuE7D3G8Z0XJ4lb6JFy/NyySLOdLs+S
	 BF1d28Iq8SKSkHrTKAWbVMp5foJLZHkXaiWTOn9BZDkg/FY/xfc4LX/aBbEZaIWFaX
	 Nn2Q+uWyikNfA==
Date: Thu, 31 Dec 2026 11:42:09 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Carlo Szelinsky <github@szelinsky.de>
Cc: Lee Jones <lee@kernel.org>, Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Manuel Stocker <mensi@mensi.ch>, Bevan Weiss <bevan.weiss@gmail.com>, 
	Markus Stockhausen <markus.stockhausen@gmx.de>, Jonas Jelonek <jelonek.jonas@gmail.com>, mfd@lists.linux.dev, 
	linux-watchdog@vger.kernel.org, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/5] dt-bindings: mfd: Add Hasivo switch management MCU
Message-ID: <20261231-scallop-of-splendid-glamour-8c75bd@quoll>
References: <20261230200308.1903379-1-github@szelinsky.de>
 <20261230200308.1903379-3-github@szelinsky.de>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261230200308.1903379-3-github@szelinsky.de>

On Wed, Dec 30, 2026 at 09:03:05PM +0100, Carlo Szelinsky wrote:
> Many Hasivo switches have an STCmicro STC8 microcontroller on the I2C
> bus that runs Hasivo firmware. It resets the board unless the host
> pings it, and it also reads the board temperatures and drives the fan.
> 
> The functions have no resources of their own, so they get no child

Which functions?

> nodes. The MFD driver creates them.

Drop, not relevant here.

> 
> The MCU has no part number of its own. So each board gets its own
> compatible. The other boards use the S1300WP-8XGT-4S+ compatible as
> fallback, which is the board the drivers were tested on. If the firmware
> on one board ever turns out to differ, that board can then be handled
> on its own without changing its device tree.
> 
> On some boards, for example the F1100WP-4SX-4XGT, a single MCU is the

git grep F1100WP-4SX-4XGT gave me zero for F1100WP-4SX-4XGT, so are you
sure we have such board DTS? What is your LLM describing here exactly?


> watchdog and also drives the PoE LEDs. That is a different device, so
> it is not covered here and can get its own compatible later.

Looks not relevant to this binding.

> 
> Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
> ---
>  .../mfd/hasivo,s1300wp-8xgt-4s-plus-mcu.yaml  | 58 +++++++++++++++++++
>  MAINTAINERS                                   |  5 ++
>  2 files changed, 63 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/mfd/hasivo,s1300wp-8xgt-4s-plus-mcu.yaml

Best regards,
Krzysztof

