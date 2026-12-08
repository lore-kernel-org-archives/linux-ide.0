Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722665;
	b=zrcY0VchUxegmymsvqEvY8WREL8Yb8aQsCcG2LiHvob4oh4T/VjpN6vVqrYwP+yQUXwt
	 K/tDJTnMLxfQcCrAHXVx/ag5e2v+dbewK7Jp8UazhMCSnoFrAiZG81ib2XMGZ9W4horPV
	 VeUVUI5pLAcFrb4+sqQBw/X0FLBze9DBWuRAqyKVTPZUcy4ZsaT+aTN/XmobvApbGpOcV
	 nlgahdJ69df1DWhD+IXPiUi5ZXaKgLSd9wLfPEJD8IpFVKE115EDbCTrrBXkk6YOJ9ZEk
	 6k7fW/usit1Y0xUQZVbyFXnTQOkpMEPn4FEzjfDdRafd/pGw/w7g9kZatSlk+wVGQXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722665;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=oItG3iYvzxozYdDbalv351WF814HnVK6Mtbq/0Eva6c=;
	b=2+CuXInOkARKA0q6DamSQgg59B2zbpfnNYqZp2NIhpQ6zkBPimLVN4Ld1XbAe3pW2R3n
	 RfLjA+sg/FJVvOVR0QZSsLkmY7ZKfhsBo9AAz3i1pytQ7wxt0wKls42arpuBV0ng5i+n2
	 0ebHpEmx3I2i3ORyPJ4Dn5R2kz7iz5wNoyGHYUaZQngkWyox/Ox0xQKqVs7wlBB/lMlm9
	 Mnwt2N2mI3apQGjKsisRPqSOey84CEk1ISec8AiWOc4LQEpgqpPZhYUyZfiXMeg+9VABu
	 mzecfFF+dL2qacdbseXcWStd4BKBfHGVFnjCQlm2ua3+KCaPcezZ9VMJAlpmjigcWcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHJ+APTO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D8D606A31D;
	Tue,  8 Dec 2026 09:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHJ+APTO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 979091F0092B;
	Tue,  8 Dec 2026 09:37:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722664;
	bh=oItG3iYvzxozYdDbalv351WF814HnVK6Mtbq/0Eva6c=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NHJ+APTOwv/8OmcrvwRpUmEVE0EtQE77U3xmJoknj53eLFRSO2griaPyggr9lDqBv
	 YMJD5AQdzl7Vi17oAfGj3AmZpUHE0dUsNOpx6EJbCyteq6PN4K9ozje3aZ4SuyHrqO
	 yPV8BTozwXdyOVi5OZfYJ61wuytMec9Ir9PPCTu8tW6nK0vVb9ckLzSjXVcC7hRxXb
	 Tj/2EunLBH6lwh6zxT0Ar6XPDI3sZ+zjIf2ow8ezgQvsbkT2/4ECoX2xZoEWB5CsnP
	 9Thba35SidmLuNZKXUx7Q64L/KGb9XsioJlB0dKMoPJc01A3qd0Iwxq7tsmRRBeRzI
	 8RzjOXtqy7NWw==
From: Niklas Cassel <cassel@kernel.org>
To: Damien Le Moal <dlemoal@kernel.org>, 
 Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: stable@vger.kernel.org, linux-ide@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261205063914.2524991-1-praneethb2002@gmail.com>
References: <20261205063914.2524991-1-praneethb2002@gmail.com>
Subject: Re: [PATCH] ata: pata_parport: fix FIFO drain to read 4 bytes at a
 time
Message-Id: <179672266336.3179555.10732414991714899078.b4-ty@kernel.org>
Date: Tue, 08 Dec 2026 10:37:43 +0100
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3

On Fri, 04 Dec 2026 22:39:14 -0800, Praneeth Balasubramanian wrote:
> pata_parport_drain_fifo() flushes incoming data on the error recovery
> path by calling the protocol driver's read_block() with count = 2. The
> kbic driver requires count to be a multiple of 4. Modes 1 and 5 of
> kbic_read_block() loop count / 4 times. With count = 2 the loops do
> nothing and no data moves. DRQ never clears and the drain loop runs to
> its 64K limit. It reports 65536 bytes drained even though nothing was
> read.
> 
> [...]

Applied to libata/linux.git (for-7.5), thanks!

[1/1] ata: pata_parport: fix FIFO drain to read 4 bytes at a time
      https://git.kernel.org/libata/linux/c/d931ef03

Kind regards,
Niklas

