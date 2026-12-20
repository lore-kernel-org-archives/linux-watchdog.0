Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747415;
	b=xUAjkKEozUVudTwY5Nbxs9vzLJjFl3RviCzjC3M6Q8O/1In9yXAOcfegolw4yEuk+/Lr
	 XtK8RMT4i682SkS4Ds9DqaNNz9Bt+hhGPV8XDIDWn+3A3H4/WcOCB3rt6rxKgZAu4CStS
	 2IK9MDuzywsnXCZuDgU/5ckplcQIn9vDKKalePtb5JyNOO8v6yrT57Gknu1K6kzN/bvCI
	 O6pOQRbMdO5hd4B5ehIIRgon5CvWmVj8gWUEHVYcjUypXWqNxW+h81ultMWh95VcCqNNW
	 oFdQKEZIgIU3AiiNYOUSgCZJYyPTdIriMJQXkBcCd85T/E/5nADbigc1pK2F1xrqnNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747415;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yrAJY3fmBEwwF/Y14zhnHnNgs0GKwLkmbLd209dMBwU=;
	b=arv7VBh+A2g/0R/jsTlMfSloEwe75IsC3DgunvfIQlS5g7oH/AYZeyEPbgRdttYR39GK
	 sBXHaLDz2GFAbmfgd7rZD7i7TZNKJcunWf/POVjfELwHmJ9Sxutsc+tRgF+O2AZ//puXw
	 yKUNyPVMfDX70s5Bt2iLywNUDVj8wmZFikLElVH/+4jAnHitw/P49JnlLuJMTuBgFAwhU
	 H1VXRhoClLcoSNAXHeA9inSZiDGGjXqG8CNC3WNQush8tSQLXM5UtmyfOaGoqarEHDvhu
	 prd6gSkub80bCpONF8rzXg6Y/Dd1tw39xTIxsn5IJAyZnqEm24h0JaaegDznX26NYEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llLPe3TF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA318606A31A
	for <linux-watchdog@vger.kernel.org>; Sun, 20 Dec 2026 06:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llLPe3TF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7A9F1F000D9;
	Sun, 20 Dec 2026 06:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797747415;
	bh=yrAJY3fmBEwwF/Y14zhnHnNgs0GKwLkmbLd209dMBwU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=llLPe3TFEqUppZyVx0FOIqHKZ9zODGrMBt1+/oO1T5MBoDa9mid+vQ3bzDnBZOVMH
	 rWdpGemJeP40yXSWbIYYoLYRRpMMMObAbVij0vPA0ouwRP2h8dXkzTXp7oMzFXTN+p
	 zBn5E1+ANCqkFmxqLQ5HlfQvUyTu1/fAlKCvpqxggndYNSqn7rHiiIkYKTTy3ANBrX
	 4KeMnxguqe3ZLXUO2RciamLd3uJcE5VErydz4aoZ1IDxLngZaSQW7Nf4IN7xnl2Ty0
	 ME/5Bs6QoFVphA0tWCvqsIAdq43PeGuOmOQHJsyEmA1FjfYqKar0WsV6KVv4Mx2Ibx
	 yM2Qkl8aX7SVA==
Message-ID: <sashiko-outbox-280124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] watchdog: pcwd_pci: do not report a timeleft the card
 never sent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Chao" <liuc63@xiaopeng.com>
Cc: linux-watchdog@vger.kernel.org
In-Reply-To: <20261220061012.1702953-1-liuc63@xiaopeng.com>
References: <20261220061012.1702953-1-liuc63@xiaopeng.com>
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
Date: Sun, 20 Dec 2026 06:16:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] watchdog: pcwd_pci: pcipcwd_ioctl() maps -EIO to -EFAULT on
  WDIOC_GETTIMELEFT
--

commit aa96069f7c645c55cd4f6d151f23da00c6b8490a
Author: Liu Chao <liuc63@xiaopeng.com>

watchdog: pcwd_pci: do not report a timeleft the card never sent

This commit checks the return value of send_command() in
pcipcwd_get_timeleft() and returns -EIO when the card does not respond,
avoiding computing the timeleft from uninitialized stack variables.

> diff --git a/drivers/watchdog/pcwd_pci.c b/drivers/watchdog/pcwd_pci.c
> index 8c232c760ee54..002db430cbb5d 100644
> --- a/drivers/watchdog/pcwd_pci.c
> +++ b/drivers/watchdog/pcwd_pci.c
> @@ -418,7 +418,8 @@ static int pcipcwd_get_timeleft(int *time_left)
> =20
>  	/* Read the time that's left before rebooting */
>  	/* Note: if the board is not yet armed then we will read 0xFFFF */
> -	send_command(CMD_READ_WATCHDOG_TIMEOUT, &msb, &lsb);
> +	if (!send_command(CMD_READ_WATCHDOG_TIMEOUT, &msb, &lsb))
> +		return -EIO;

[Severity: Medium]
Should pcipcwd_ioctl() propagate this -EIO instead of turning it into
-EFAULT?

pcipcwd_ioctl() is the only caller of pcipcwd_get_timeleft(), and its
error path was previously unreachable:

drivers/watchdog/pcwd_pci.c:pcipcwd_ioctl() {
    ...
	case WDIOC_GETTIMELEFT:
	{
		int time_left;

		if (pcipcwd_get_timeleft(&time_left))
			return -EFAULT;

		return put_user(time_left, p);
	}
    ...
}

When the card times out, userspace now receives -EFAULT instead of -EIO,
making a hardware I/O timeout look like an invalid userspace pointer.
Returning the error code from pcipcwd_get_timeleft() directly would match
how WDIOC_SETOPTIONS reports command failures in the same function.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220061012.1702=
953-1-liuc63@xiaopeng.com?part=3D1
