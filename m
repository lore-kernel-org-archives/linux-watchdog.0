Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041227;
	b=ZZks65JFPtrVdXJOLQwEiHbXMAYNAPw9cAnsbQ6TcjOnqsgvwVkSL6pT8zSWfNof1nDX
	 dQtUguqyuhWlgryp6NxqY4x2xWz0WTiw4HSad5iQSVe83xtMoW3nsRTSaN81iWDrtAbSP
	 XJ22a3zP39WUtM6bY/h9NdP0t0bIlvlN2Stg9A/njOpoS+Q0PDH1MQ51elsLNp5WEnfiX
	 IzI3dQYJQJf4f1pLJqL1qO1eqsgAlqUCBuUTEsrKwkMYK1ZOsiBYUKpI+1vDCB7Xwm8eE
	 uzLo5zbRvrUOzsZ9vIspVZHEDTDtmMWxB/WupwI+Br+a6rPrBO0voH2ozW3HSIAWSkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yK1dZqA5xh5iDgDmv3Xf3/HQuhReg7ol2weV75vJVe0=;
	b=x9jsHWIByHMMhXcFhGZBHpnI/YzZyXhzh39QYjJhdUcttsvsThB+ZOsGdnmENvk1j6Wj
	 S8httiwsr32Zg6bEqgYaoB4AwB37rUlgr3/FRLFcnwvsEHtLtpSKwo9yWM3WVf6rYp4SE
	 0LNjqP43L9HhM8mxRZixu4V+7yfY81XVMOpLVyB9j6T62kgiC2lx8gmdBSHb80VvKp3gL
	 ftsxbD+D2thg5UX0N17Ax08EJkMOQd4P1CfcfpR3254xaVFng9OKdzH6AxEYdHb/1OD6G
	 ndylaSWiodulo14ZkS7FoFCsbhaI5HKUnZKzbKv1TKZj4qwz7U2Hmkg/rbbqPfvmV5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ml0+rxAv;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D23E606A31A
	for <linux-watchdog@vger.kernel.org>; Sat, 12 Dec 2026 02:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D23E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ml0+rxAv
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04f61282dso8919415ad.1
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 18:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797041226; x=1797646026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yK1dZqA5xh5iDgDmv3Xf3/HQuhReg7ol2weV75vJVe0=;
        b=ml0+rxAvD6gtCzrpFlj4RS51aYOCxhutk3oGqiLNQKYM3j+O5181JUpnxLogIM++RG
         8ZeoaWVNOer6yRwO6NyHVBecAkAsrWIBtG9XqFJ8/mNgqC9cBo5QfyFj+FpiksVkS9Zy
         dZ7Vfes3aQR4OunD8X8PzWLvixDgDiWgaWvxKBGvh3qgxKopNr5GkXkxolRe4nxtTRKh
         7hjtfVuoX8J1+hWydnzyLAUcxjtJ/P05N0gNx4uokPNl0jI/1V3dc5BkQM0O88UbuE0n
         Cz6QB4OZPa4Iurco1xnPsa2NlP0FN0wwmzsQUuiYXb4hjQTEhFhFzGE3fhQjWoBbjZOc
         lwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797041226; x=1797646026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yK1dZqA5xh5iDgDmv3Xf3/HQuhReg7ol2weV75vJVe0=;
        b=MPP9tqIGlKRXHzcRc0F0X7k1qFAlWigMQmEDpyBbHa1Opup7j8PUqpy8yxn9EsbvfZ
         fqpMhLPwF6e9Vxi+Dhv1QqJi0BSC09wGlni5kCbWQTHX7DdP6rZnTuwhMeCni/VcwTrH
         I1V++tSSRCUxaTMP9G1Z2TeeKvHdXJAHcZW0xLoUlEkJhCmE6d09LsfaYLRjjnpPcDsW
         YXh87UvKnYpvhuNF0SEVrIJ1wokfiLSQc0L1ZgfGJP86iSSj5coiaendwhmVUIItwEqA
         fZaFdXUgsyfv9aloFLgCdppMWhgoDTuGnDrXJKJMI2EovcQ/nRyzLX/G41FkOL8mrycT
         JvDw==
X-Gm-Message-State: AB4q+uHIOoNZT6+l8HTv/PblaaDIA+uZStQTorEr0FL2N/YkzKaMex21
	w0jEexrnhvwDe0KXNx4wN/MVCSUrvaUSbDE9l+Dyuj1OC9ztPy2vwVfh
X-Gm-Gg: AZFdTZdR4vDassut/QMnF9a/cPrshD02AEjqIQuJJ40YFDA5m88gRC38172hu1LEUL2
	T8GrncCWwCbOo3l1eqwDZLLvQvBlmaoiHVMAudsTUB6mBZNLGNLuvOhw+tdMohS2JXK962t4+Ew
	BJmSQkfTkPxIJrMXF42Tf1N4ocryeM1dSykT5jq1CGNj2joNXqLIN1CL9t6jpkGYleTzlJ1GBPP
	xD5mSN2Q0DYpg4ihZT6p4uvmgp0x6IYZgLAi4D8pjO3bEiTKxJLBVRuT2upD0a5+BMZfClxoitO
	Kn2DtOYI1LYZZaJZ8sfyDhbg2qUbwqANmRH8gkm7pDhraZCz8BbNekSqqvXV9J+sM9PZaw5Zhr9
	l46c4cJMcNQvS+7SA4UNJViHMoF9FiYqcU9tUzvf4x6zLharZtoNuPwIUx/MTFON9ozrHnnwgB9
	FU0LUNmycp9OYWYtVSHyCqpXK5PYX/Km6jpk96tHC2moYoj2+WUrqldGfOc3G9yHE8abPv0npb/
	fkr3GMhs5lVLHqmJQGfgKMJCYoazleaE1ol7DmUhYVueVJ7y7WD4GXtBBfmCQVtaj6X3O5MkLNx
	vYNMVr+Psoi44i6uxjbGW4c1j3dzK73esqkQzjFvmtLtIOTYEmGdKvhsV8+d7Mx+5FdyTNg7xVE
	SK38FyGx4SwojPTaz32TwDWu+v4srWSxEz6xbLD9pC2MxamhtKVlX7f/eBZPdTP4GLnKIF8xWnd
	E5uOtWxUNRrlevjv56DcAddOrYAkOrPVMapm3yWzqbJseQ/KlB7G7ZiCX9Hyy+AlHitAxe+qMcu
	v2lSV0E
X-Received: by 2002:a17:903:2c9:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f47bc41e63mr44075075ad.38.1797041226421;
        Fri, 11 Dec 2026 18:07:06 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9760e5sm28989415ad.12.2026.12.11.18.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:07:05 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Kumar Gala <galak@kernel.crashing.org>,
	Timur Tabi <timur@freescale.com>
Cc: linux-watchdog@vger.kernel.org
Subject: [PATCH v1 0/5] watchdog: booke_wdt: fix stopping and the timeout on 4xx
Date: Fri, 11 Dec 2026 18:06:47 -0800
Message-ID: <20261212020652.777628-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 4xx (tested on a Meraki MX60, APM82181), the Book-E watchdog resets
the board when it is stopped, never reports a watchdog reset, is not
pinged by the watchdog core when the bootloader left it running, and
takes the timeout in seconds as the raw TCR[WP] period index.

1:   do not run the e500 disable sequence on 4xx. Period 0 is the
     shortest period there, so stopping the watchdog reset the board
     within milliseconds. Keep it running and let the core ping it.
2:   report TSR[WRS] as WDIOF_CARDRESET and clear it, as a normal reset
     leaves it set.
3:   set WDOG_HW_RUNNING when TCR[WRC] is already set at probe.
4:   convert between seconds and TCR[WP] periods on 4xx using the time
     base frequency, and let the watchdog core handle timeouts longer
     than the hardware maximum (21 s at an 800 MHz time base).
5:   update stale comments and Kconfig help, drop the "driver loaded"
     message and a redundant MODULE_ALIAS().

Patch 1 is a fix for stable and comes first so that it backports on its
own.

Tested on the MX60 with an OpenWrt 6.18 kernel, under procd's watchdog
daemon: stopping the watchdog with a magic close no longer resets the
board, procd's 30 second timeout is accepted, a watchdog reset is
reported as WDIOF_CARDRESET once and then cleared, and a hang with
interrupts disabled resets the board about 21 seconds in. The TCR[WP]
periods were measured with a test module: 2.6 ms, 42 ms, 0.67 s and
10.7 s for WP 0-3 at the 800 MHz time base. Not tested:
booke_wdt_enabled=1 and kexec (patch 3), SMP, e500 and 47x, whose
TCR[WP] periods are unverified. Every patch builds with W=1 for 44x,
47x and e500.

On 4xx, unloading the module while the watchdog runs still leaves it
running without pings, as it did before this series.

An AI coding assistant (Claude Code) helped analyze the problems and
draft the code and commit messages. I reviewed and tested every patch
as described above.

Rosen Penev (5):
  watchdog: booke_wdt: do not reset 4xx boards when stopping the
    watchdog
  watchdog: booke_wdt: report resets forced by the watchdog
  watchdog: booke_wdt: tell the watchdog core about a running watchdog
  watchdog: booke_wdt: use seconds for the timeout on 4xx
  watchdog: booke_wdt: clean up stale comments and messages

 drivers/watchdog/Kconfig     | 10 ++--
 drivers/watchdog/booke_wdt.c | 98 +++++++++++++++++++++++++++++-------
 2 files changed, 87 insertions(+), 21 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

