Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989236;
	b=ucxmiezXp9nLBKNI1slctYjn5B9cOGv/M1onnkFKyC7sjMXr9/xE6oy0+p2tQHdr3yQp
	 c47LM20EbVoFVhQCzyd06Ex1NX8pcI80xHJWR5y2MWL3JTXrRBPZWSAHXaqNIJT+3x1WV
	 Eu3LZf9tg1J+pgPnVvhEmQJV2cPraSIConqBkI+mIk/TteVOZNYU8THGf5YU+j1fe2AuO
	 Vy7O5BJVYv44phVIydtBAS6i7F15olIEsk93n3XgKord0mO6FRn64+t17/9NGWT1tjv2Z
	 gFc6GmJHQ0kutY3dnPMEM//Qdotg4hXtLYupQVdqTp/9pMhpBX2G7IRjKQBqdnhkW1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989236;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HGTyNf7YORB5OhEv6u82CeAGC5H4SFzpHBPOjLfVFuo=;
	b=q7S1d6qlkdKGK6x60JOhskI5QALjogedR2vXr+RzLwMCdxuhQ9Rh8AEvCSuS+yFZFZ9t
	 P+h1B0cCsr82DTp9JwsTV6T9Mb4oOWVyv4CHpwgTDP54vZTsjrVEacX5EfwLvkY/KlTlj
	 CkZzq9r0wMEP5V58/C9+ihYKaTfwKQikOwRih49p48yuFRwgjPeyr+GHNQMcsvRoo01nR
	 jLs7B5gOT3KeIUo9ig2XvvUqN1tj0dZYav1NHifK9eSWV1Jxl1OlC6gMI7lpTOs0Hrokj
	 pUAso6uq3QINdcsXVPHsDmHomwTKYoNh4SAeNYgNfmKjddho8bzZAqKxBGmu/aWb9Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjjHhD0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDF2606A33F;
	Fri, 11 Dec 2026 11:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjjHhD0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC3F41F00A1E;
	Fri, 11 Dec 2026 11:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989236;
	bh=HGTyNf7YORB5OhEv6u82CeAGC5H4SFzpHBPOjLfVFuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bjjHhD0MHwXylR3E4F4cdolKndtxJ54T7Us8GZNfPWlWfxnyH/+KPhY5sp6mdZNqD
	 F2a+tRxT3PGkNer+PQAeSD1OGUJIZKBQLIHpLXbBY2LIu1+vPCPka07dJ84Zp0E4fL
	 hugTogt9DcOBDPkkjDmph3Zxri4liPgtUanUL/PTqnU2BV+AGx5LPkvTDpp8dIk+Ld
	 FhhF5tKdNh+Qv05zBmbrk04qq8KxGSI0utGeAql1iqbCg5vuwRy4J3kAOwaChR+SuG
	 KqYBXWoni4ifz7X8qoOjFUuzYpopbSaAGjYFkVoFyHIWU6x3SJmJFAqxHCp11jgr8R
	 p0BXIGoGV7IBw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-ide@vger.kernel.org
Subject: [PATCH 5/9] ata: libata-sff: Flush dcache page after ATAPI PIO reads
Date: Fri, 11 Dec 2026 11:40:16 +0000
Message-ID: <20261211114020.3542807-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211114020.3542807-1-lee@kernel.org>
References: <20261211114020.3542807-1-lee@kernel.org>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

__atapi_pio_bytes() maps the target page with kmap_local_page(),
performs a PIO transfer, and unmaps it without calling
flush_dcache_page() on READ.  On architectures with VIVT or aliasing
VIPT caches this leaves stale data in user space mappings.

Call flush_dcache_page() on READ for non-slab pages after
kunmap_local(), matching ata_pio_xfer().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Closes: https://sashiko.dev/#/bug/linux-ee7af681-ebd5-4019-a592-7a15a38a0103
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org

 drivers/ata/libata-sff.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/ata/libata-sff.c b/drivers/ata/libata-sff.c
index cf2b49457456..84ba6740fb69 100644
--- a/drivers/ata/libata-sff.c
+++ b/drivers/ata/libata-sff.c
@@ -767,6 +767,9 @@ static int __atapi_pio_bytes(struct ata_queued_cmd *qc, unsigned int bytes)
 	consumed = ap->ops->sff_data_xfer(qc, buf + offset, count, rw);
 	kunmap_local(buf);
 
+	if (rw == READ && !PageSlab(page))
+		flush_dcache_page(page);
+
 	bytes -= min(bytes, consumed);
 	qc->curbytes += count;
 	qc->cursg_ofs += count;
-- 
2.56.1.987.g2ec0ab4260-goog

