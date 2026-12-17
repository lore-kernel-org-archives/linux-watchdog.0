Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515962;
	b=koKpjaF+gNUdbXzDf8fafT2BiVjSmqUjis9/Nzno+knE7/enJPCREoPAP4k+FTs2rtGR
	 TKgLCEvi2QgKVfnV7W0Ub+kuqPYoppd4R7JVGsYt0nB2tYKlprhH0bwzGg6+WUYdgq4/c
	 aveIr62UiKAMMUj8HNPnJacV07PoPHVOajemPzcGzZTq9Q1r/2Efc1m5xJrqXUXRPpabI
	 +HHZeB7zQenNlrZToO/jzRzDWYoJLXmDTEICqKoAE8MclZhpyv0+K9cyADJZqzpu0Pqko
	 wKmka45cp/13BpL6em1y/7K2403OY1jyt4S4Wq/92gAfUFdpR/QOFpcBCLUfy9ureqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515962;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LKVO7ZI7mS/iwHIwxkGe6bK4/8gzDdtVdPXSYeqPvMI=;
	b=0xPp8vVTfV1KGpvz1FP7XwTR7KO9FYBeYDQZ4OjxHncMapgPNEoreVobr3NOMbX4qhxu
	 Gs6BqOWMNGyHFJM2sA2s2p/Jwg5MFnHiO6xXiVC1VbR+oh01CYuTwLuz8zn0uQXVYKbeN
	 w2deBqL/AqDal8UboVRCgeCMX0XvDkeNeKAhJQSdM5DMTeajJ1m+wfwEWWdyBMva6CUiE
	 oA2C/p5KCos6sikgQQPEr8k78YYyqa/6E2QKtVc3jeRPs395uIwplWBf+ImjIUwvM/hNi
	 yq+TZIXU5wgVbPXvZPzcki7I/srX00bTQVrEI9QnwUvIA2/O5wfxIrDgX9+p0N+pv5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wf2VRxmz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742BC606A31D;
	Thu, 17 Dec 2026 13:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wf2VRxmz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC5741F01565;
	Thu, 17 Dec 2026 13:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515962;
	bh=LKVO7ZI7mS/iwHIwxkGe6bK4/8gzDdtVdPXSYeqPvMI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wf2VRxmz0sFKH7WEMbkySLKvJRwCPJMD0HxbaszYjILVAZxj89C8tsu6jj9x5xnrT
	 ssWRy7NzjHsHirbznrCrVL8xS+uDTmTuvdGsbg4XbVL64sP9fhLz/4FUQ3odz+9PgY
	 b6D1K+u2dLsVivaHqS3D882w6hxtDcJTxISdt+KBe2YzvajhnQDph4pBWgc1f1a7bg
	 AfLjHCSW5NK0unYEMwzYSdgDpmIGnOO60JnfoCYn2xg3nGbMGDl3d4B+jV/wjVYbjU
	 3FOxVWfkwh8gHtQcD96R/5NJFSvLvSNpWPHo2IB1X8VqbbBgEhEWRcZtC9XeNc3X2x
	 TKl9EXnWB9ZVQ==
Date: Thu, 17 Dec 2026 07:59:20 -0600
From: Rob Herring <robh@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Shiv Prakash Gupta <shivprakash.gupta@nxp.com>,
	linux-rtc@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
	conor+dt@kernel.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>
Subject: Re: [PATCH v9 1/4] dt-bindings: rtc: Add NXP PCF8525 RTC
Message-ID: <20261217135920.GA3713723-robh@kernel.org>
References: <20261214104116.8216-1-shivprakash.gupta@nxp.com>
 <20261214104116.8216-2-shivprakash.gupta@nxp.com>
 <sashiko-outbox-268340@kernel.org>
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
In-Reply-To: <sashiko-outbox-268340@kernel.org>

On Mon, Dec 14, 2026 at 10:52:14AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Low] dt-bindings: rtc: pcf8525: redefine timeout-sec instead of
>   watchdog.yaml ref

Not necessary.

> - [Low] dt-bindings: rtc: pcf8525: missing interrupts to interrupt-names
>   dependency

Yes.

> - [Low] dt-bindings: rtc: pcf8525: interrupt-names accepts duplicate
>   intb entries

No, interrupt-names entries must be unique already.

> - [Low] dt-bindings: rtc: pcf8525: vendor nxp,xtal-type listed before
>   timeout-sec

Yes.

Rob
