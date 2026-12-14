Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238429;
	b=t23dLPxN/ce7j2HrG5K3d2UxRs6zzJ2R3Tts+DqaM4mO8zpKxyEIcZBSLcl9jW4Zju00
	 Lqm3w8ZMsUeMbRinNieYe4cVHZmSZNlNw254Vez+z6bAsigcXUJOjrtgFI56cvLVVyGl/
	 sxVb5tw8ZuCgaFR0u+Q35JfDKeBwdaRr7T0H49n+ufASONnRxQh/KcIzLVKY1NOdCw4xs
	 G0dtmf2Cq4o+rknUrYY9sLhEVOVmZjt85LSy9kIf84bdBdigVNFs1TH1+3w3/aGLUkcYt
	 zC+zc+Kq5MDjkoURE2ewmvtpimrv7A3x0DRse8Tt2+i8J8Tew7FOFnTEZM11j7m5r4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238429;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6sZpZzf9LQOOiTIckfwQ58W2mP57UB7rquCzmLU2NAk=;
	b=VZL625bSeu+nrAE6zfsyLkyoZgfpWB1Px7XvVULGBqeVzdYubUsCMsUEy67ZgNkWCheX
	 XQaUPgAeqj5IXFxgGCH5rrNexVN1902MkO9nqzwpcgqmpOwrpz375y7zK+792GpfAuAqy
	 ybYbEb3IEkunvbHGxf2ZrXUs6I2KErMnNgKna3IWCPDqov0uYN4lVS6nya5GdHmGdLKSK
	 tapRJsfVsZwHpBZbfBaMpLndZQ4Dgzuu6YP6B+pBECwZhZQS4AxjLEtbhuKY4xDUy9W2n
	 91cnj6suUJlIZjTpSRlETl92w02Zw18tuputVWH2OAl0cIXQ4bdtgwEXNmHrX4Dxo2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftUfs32B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id BBB36606A31D;
	Mon, 14 Dec 2026 08:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftUfs32B
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6F6811F01564;
	Mon, 14 Dec 2026 08:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238429;
	bh=6sZpZzf9LQOOiTIckfwQ58W2mP57UB7rquCzmLU2NAk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ftUfs32BCqB2aDStEt3XUEW+4zT+qY8HaSDrTDYzW+VTm1zLBtxkDK6vbOaCG5Lr1
	 pl5tVAZv7H9kKsXoFsfBDcmxQO5iw15lS7aQlwYjTTehXpifcE3eIDfzsCy+ymEVhD
	 uqVEVToKkoDeMeFJcYmC9FPYjuBW/cNl9Ek5LWlwyvyPp0vGl6MoLdyEbsNgPCyoEL
	 cV/70MRRtqPmNGTL5b+tTuNiXyF9AcZDvDWZMNGfSD9fwmF+A28Yr0IxdWmdsV+YUj
	 XMYtIczEB8W8Ykws8qkfTM4Rd9BHDDYC0VcPzHPbSlxWvePpdp5O9Fxt/yPSmpKVf1
	 qzeZSgPFpepTQ==
Date: Mon, 14 Dec 2026 09:53:45 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, Anatoliy Oleinikov <admin@wizle.tech>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 2/2] watchdog: gpio: Support enable GPIOs
Message-ID: <jlsx4j6522kmrbrygiq4h6mcm4y2rom7xombdpsgqmm23sv4e2@p6izmvujemxv>
References: <20261211-gpio-wdt-enable-gpios-v2-0-1062e1611115@wizle.tech>
 <20261211-gpio-wdt-enable-gpios-v2-2-1062e1611115@wizle.tech>
 <sashiko-outbox-264157@kernel.org>
 <54b3b939-22e0-4a8c-ad0f-bac78a837878@roeck-us.net>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <54b3b939-22e0-4a8c-ad0f-bac78a837878@roeck-us.net>

On Fri, Dec 11, 2026 at 11:49:21AM -0800, Guenter Roeck wrote:
> Hi,
> 
> On 12/11/26 09:41, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 4 potential
> > issues to consider:
> > - [High] watchdog: gpio: gpio_wdt_ping() re-arms enable-gpios and races
> >    on reboot stop
> > - [Medium] watchdog: gpio: gpio_wdt_set_enable() ignores GPIO errors and
> >    caches state
> 
> I am not much concerned about this one (almost all callers of
> gpiod_set_value_cansleep() ignore the return value), but the other problems
> look real to me. Please either fix or explain why the problems don't apply.
> 

Most of the callers of gpiod_set_value_cansleep() ignore the return
value because it (and its variants) used to not return int before commit
8ce258f62f90 ("gpiolib: make value setters have return values") and it's
not feasible to convert all the existing callers tree-wide.

All new users very much *should* check the return value so sashiko is
right.

Bart
