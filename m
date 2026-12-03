Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796295751;
	b=0y4XnlBdi1U5/QdqGRe5xAgwDH4UF5rK1CEZ4NsMrmIRqYJXWeLWmJxMD5qz61wQsuDs
	 aKkDHNJrWl/F5hAy9PStLB9Jy9Vok12HcZvY7dx99k9pNKQnivcXjX6aJFXdzANjZehlN
	 Nc0j3w/QKwJWCwSMmWm3muM+eFhJxVYzH+AMg/343+MTouoTjVZHxweb0SPk+sAawujMm
	 CIWLmvC1tr4IltYbgG6huzKiTVWnuphFqj49H6lhAupp/9rb/rykl3TR0EuJpEmD2JJXk
	 dD5tNEN94dsPzyYU/WBvWWkDWTIV6+zIhAb/3mqis1131c54ZoS59u8XmVn0+O8erCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=sUFHBUlxdMfYlzpG8Hfgx3l630AImfQggJ07Z+HMYSw=;
	b=UM35eF+qrrZzLnLmjC5jrlXzjDW/1UAqqxRXXdV5y5NXb/GS56HB9/duep+vm/4t0vYA
	 1XV8OlAR1Iv5/eXZq7rWBFmyBpVL9XrFPo3UwiSYn00jdtR8li8oFR+Yv4HoqYTm6O2Oz
	 8LoXjThWq7B9iPK8rNiVFHh0WK9qdGnHkGMj9EE/+AZxSdte/IBOM4to34ukBLKOYpK2x
	 7cUOTo2PpRCVjwOTravKRWJZn8A2zYl5XV39mguda1LY0acWInVC39Rj6ryuVXkuMuzuF
	 LL7zQsMdZovUHiOJkYnrYDxubnzUWSzmwHxv6o2u2iOmusYQjBmZnTcwMKqyuL9rbxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVHs8P4E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73039606A322
	for <linux-ide@vger.kernel.org>; Thu,  3 Dec 2026 11:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73039606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVHs8P4E
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso18706894a12.1
        for <linux-ide@vger.kernel.org>; Thu, 03 Dec 2026 03:02:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796295750; cv=none;
        d=google.com; s=arc-20260327;
        b=qZdZaC/ZGOM/3QsMTeyIsxp52TeKJDp68NvmPllkoHubmhsDW1TnTNEAsnj+Nx3yYm
         ghn6WwYKczmp63XtRfeXGX1zNKtVr549C4Y6kBfAqWuKxmWI8tU77PRVZhamsnergq9Q
         ZZU5VVkSqEdq28RKkfG5aou+HE/Af+nkDqNY9RxcXyvt+ZYqD6IBHs5dr5UO62iX3V+e
         MUgrMHxKGOR510PECPbjZIIpQGErAgEjBR4T1Q7HCukCKSNkNBAz0ranGFXnWLvxFoO5
         SZ9v14cpDBN+qjIHuYhLxb3pht18c9f2apwzhkpz0pE7IkSbuIb52XXrYqff371uCl5F
         cdYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=sUFHBUlxdMfYlzpG8Hfgx3l630AImfQggJ07Z+HMYSw=;
        fh=8hxoBfN22OXCUD8zAFvBdFGckb/SzR2+C/0NnFoQrSw=;
        b=R13kaAfWJaVmgH7hHtXY7XzDnENKOTi1DEHOE9XwS2NOEW5IqTlui8NfTe4/T6Xd6b
         /JqcO77FRfzvwKxsG4Pc43RC3lRL94d8vZO+NZAnFhie+YBOotpnO8dIiwJUUSneNmS7
         bMb2Bou95VDtVv9Kt/6CmLuIaM+gtKwIwKMT6hF+7NBUWh1mb4v6qK2nP2ESHgwAY+W0
         8hPQgYELkEGi4T2KCD3ikg39W4zIIN3Xcqnt+nNZc9Gs7zbZ3dndwY42unmaDIkVRUkK
         PtmW4pXT5k/2gYja4Zj7ygn4sSenwAyR9wuDMtQZq1U/yRjBbSWyBKxpvjdyhE7GOpWC
         +GUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796295750; x=1796900550; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sUFHBUlxdMfYlzpG8Hfgx3l630AImfQggJ07Z+HMYSw=;
        b=MVHs8P4Ez1m4VnI8AvU5zrQzpEE2d9/MxByj+yUCK0BP0/9NXV6n+TGtXAJIpPoax6
         +OzrpqqO0RfMZ1g98tvszKbJPtQsJwykr5+E3z90ZwT/t20ZxutsyrdeGxAS+E7m+3Sw
         1u+Z2nvZoQe1BQHa61dtErfRbrd73Sb4F+a0K3owXkTBEDkBLrj41XWoHGN8SOS94WZP
         XIFbp5xn0LAg6mSU4FYt5evEOOj8+Z/VgyLtK0psnDOPvg89Q1vZNmL2yMbG/zrhp2uj
         +rdlp/VyFBkERyNL1XbRUeSBSNUU8h+o0ZG54JbYW/j5E/VEjEvQcfYE95enhxj2pT9o
         3wYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796295750; x=1796900550;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sUFHBUlxdMfYlzpG8Hfgx3l630AImfQggJ07Z+HMYSw=;
        b=mczQ2HUB4CHeg2kMxRSCh+zeS8FSuMtLHEAuOcuoZ7Tq9W/89+dk7zw97Utl2vFYD4
         //sJwWgyeYKulGP4yBuejMYvL09vO+WS4K7owFCNIipowFr1oqoY5lV1S0jXq+t7+4az
         Gu8D3mEQ7J+TMr1zRQmC3P7HK3MnBXpGKob6xwnmOuq7u70jh2C4dUi3mOyeV1FWrCAk
         Ebu6QrxeCWopo9eSJx4w9qorF0ijGuZKIYWAL15PbA+uWkQH4r+GQTU7PKg4MLAlvDVa
         7M6fn9KuAkbZVh7aArGLUI82gG9HuufM3rMFRIiNVNd5WZWTNRelh4rpycYr18q3AkkM
         6TJw==
X-Gm-Message-State: APuU4Z94TV8dQn/b7MyCDV7ke3nShuquNVaIU1ml9/lKbwtUzzO1PeM5
	GMmoROikjWfazYcMTpPO951hOBLxuP4RPClzIRlKZlk9/Usx/SU02g1sYJ1pAvEgfXCNNPRIG62
	jYeqFnA3Do8d53SIsbHNQ45Qo2DT/vR7DeoqDM/8=
X-Gm-Gg: AZFdTZeSYyFmX05jiO79iYlCf81wXlGk/yveKn+aGySRUMZVdK92ZpTFPMVQb2X8P8Z
	rpA/G1CyY2zITBGq5otSEGtF9ZD/zSG4L8yAdf9bO8EfR/ozcmIXFc/HKlH/3Zj8sG5LzxuW6nD
	8RIgqpBBhrjvasTbRwjh9KpPpC+AymLp+d+EV2cdMxfjEruZfqhGqy1+GHvbDooisGdsLGSc0yW
	Mc7VH6fPQfHcumJO1nJ6rqXg5J4Cee7lpiV6gd0Tzd4BKu+3CtDZaJfLsVstNwwITaqzXnjvCXC
	F7ioyy+s1i1iGM+KwoaZvH/so+tCsyu/Ep3Mb7glWSrc9A3QgOIIh6rLnHj3RMRIlhL+QzUZQ33
	ecZGVb/t8WrUyOBYcoxNYVrWgh21f9HMbfSsQpg==
X-Received: by 2002:a05:6402:270d:b0:6bc:ab23:6f79 with SMTP id
 4fb4d7f45d1cf-6bcab23c32fmr648241a12.5.1796295749457; Thu, 03 Dec 2026
 03:02:29 -0800 (PST)
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: keyborad hero <xiaoshifeng521@gmail.com>
Date: Thu, 3 Dec 2026 19:02:19 +0800
X-Gm-Features: Aa3M54paNX4aGfWfPO1nGWGGi_tx7BfpCFJhLG1nwmiQSLm5Yb5vRqQF42CdE00
Message-ID: <CA+Yw5V+C-Ok0OHWV-9AfbSf+EejH54Z=0aSQgmmcGKjie5KM6w@mail.gmail.com>
Subject: ata: SSDSC2KB480G8 (XCV10120) also hits the 4 MiB timeout
To: linux-ide@vger.kernel.org
Cc: 1120831@bugs.debian.org
Content-Type: text/plain; charset="UTF-8"

(Replying outside the thread; original patch:
 https://lore.kernel.org/all/a293512b-dac6-46d8-b9fc-6dd6433816a2@kernel.org/)

Hi Niklas,

The -KG/XCV10120 max_sectors quirk looks incomplete: the 2.5" part with the
same firmware fails identically.

  model      INTEL SSDSC2KB480G8   (2.5" SATA, not the M.2 -KG SKU)
  firmware   XCV10120
  host       Intel 9 Series PCH AHCI (Z97), 6.17.13, iommu=pt
  link       6.0 Gbps, SError clean, CRC_Error_Count stable at 4

Symptom, right after the 1280 -> 4096 KiB default bump:

  ata1.00: exception Emask 0x0 SAct 0x7fdcf806 SErr 0x0 action 0x6 frozen
  ata1.00: failed command: READ FPDMA QUEUED
  ata1.00: cmd 60/00:08:00:70:5c/20:00:01:00:00/40 tag 1 ncq dma 4194304 in
                    res ... Emask 0x4 (timeout)
  ata1: hard resetting link

Four resets per boot, ~2 min of unresponsive userspace (udev settle blocks
ifupdown2-pre, box comes up without a bridge).

Drive error log is empty and CRC does not move, so the command is accepted
and then never completes in firmware -- not a transport problem.

Deterministic repro, read-only against the root disk, 16x
`dd bs=4M iflag=direct`, 32 iterations each:

  max_sectors_kb=4096  -> 127 s, 75 timeout events
  max_sectors_kb=2047  -> 4.5 s, 0 events
  sequential throughput 383 vs 388 MB/s, i.e. the cap is free

Consistent with the same 8191-sector boundary; 8192 sectors is enough to
wedge it. 2047 KiB has been clean in production since.

If you agree, the table entry would be:

  { "INTEL SSDSC2KB480G8", "XCV10120", 8191 },
  ATA_QUIRK_MAX_SEC

A udev rule pinning queue/max_sectors_kb=2047 is the current stopgap.

Thanks,
XZY
