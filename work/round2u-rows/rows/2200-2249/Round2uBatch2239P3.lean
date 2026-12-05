import Round2uBatch2239Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2239G144 : Budget r2239Packed 2239 r2239Den 2304 16 2 := by decide +kernel
private theorem r2239G145 : Budget r2239Packed 2239 r2239Den 2320 16 3 := by decide +kernel
private theorem r2239G146 : Budget r2239Packed 2239 r2239Den 2336 16 1 := by decide +kernel
private theorem r2239G147 : Budget r2239Packed 2239 r2239Den 2352 16 1 := by decide +kernel
private theorem r2239G148 : Budget r2239Packed 2239 r2239Den 2368 16 1 := by decide +kernel
private theorem r2239G149 : Budget r2239Packed 2239 r2239Den 2384 16 1 := by decide +kernel
private theorem r2239G150 : Budget r2239Packed 2239 r2239Den 2400 16 1 := by decide +kernel
private theorem r2239G151 : Budget r2239Packed 2239 r2239Den 2416 16 1 := by decide +kernel
private theorem r2239G152 : Budget r2239Packed 2239 r2239Den 2432 16 1 := by decide +kernel
private theorem r2239G153 : Budget r2239Packed 2239 r2239Den 2448 16 1 := by decide +kernel
private theorem r2239G154 : Budget r2239Packed 2239 r2239Den 2464 16 1 := by decide +kernel
private theorem r2239G155 : Budget r2239Packed 2239 r2239Den 2480 16 1 := by decide +kernel
private theorem r2239G156 : Budget r2239Packed 2239 r2239Den 2496 16 1 := by decide +kernel
private theorem r2239G157 : Budget r2239Packed 2239 r2239Den 2512 16 1 := by decide +kernel
private theorem r2239G158 : Budget r2239Packed 2239 r2239Den 2528 16 1 := by decide +kernel
private theorem r2239G159 : Budget r2239Packed 2239 r2239Den 2544 16 1 := by decide +kernel
private theorem r2239G160 : Budget r2239Packed 2239 r2239Den 2560 16 1 := by decide +kernel
private theorem r2239G161 : Budget r2239Packed 2239 r2239Den 2576 16 1 := by decide +kernel
private theorem r2239G162 : Budget r2239Packed 2239 r2239Den 2592 16 1 := by decide +kernel
private theorem r2239G163 : Budget r2239Packed 2239 r2239Den 2608 16 1 := by decide +kernel
private theorem r2239G164 : Budget r2239Packed 2239 r2239Den 2624 16 1 := by decide +kernel
private theorem r2239G165 : Budget r2239Packed 2239 r2239Den 2640 16 2 := by decide +kernel
private theorem r2239G166 : Budget r2239Packed 2239 r2239Den 2656 16 2 := by decide +kernel
private theorem r2239G167 : Budget r2239Packed 2239 r2239Den 2672 16 2 := by decide +kernel
private theorem r2239G168 : Budget r2239Packed 2239 r2239Den 2688 16 1 := by decide +kernel
private theorem r2239G169 : Budget r2239Packed 2239 r2239Den 2704 4 0 := by decide +kernel
private theorem r2239S2304N32 : Budget r2239Packed 2239 r2239Den 2304 32 5 := @join r2239Packed 2239 r2239Den 2304 16 16 2 3 r2239G144 r2239G145
private theorem r2239S2336N32 : Budget r2239Packed 2239 r2239Den 2336 32 2 := @join r2239Packed 2239 r2239Den 2336 16 16 1 1 r2239G146 r2239G147
private theorem r2239S2368N32 : Budget r2239Packed 2239 r2239Den 2368 32 2 := @join r2239Packed 2239 r2239Den 2368 16 16 1 1 r2239G148 r2239G149
private theorem r2239S2400N32 : Budget r2239Packed 2239 r2239Den 2400 32 2 := @join r2239Packed 2239 r2239Den 2400 16 16 1 1 r2239G150 r2239G151
private theorem r2239S2432N32 : Budget r2239Packed 2239 r2239Den 2432 32 2 := @join r2239Packed 2239 r2239Den 2432 16 16 1 1 r2239G152 r2239G153
private theorem r2239S2464N32 : Budget r2239Packed 2239 r2239Den 2464 32 2 := @join r2239Packed 2239 r2239Den 2464 16 16 1 1 r2239G154 r2239G155
private theorem r2239S2496N32 : Budget r2239Packed 2239 r2239Den 2496 32 2 := @join r2239Packed 2239 r2239Den 2496 16 16 1 1 r2239G156 r2239G157
private theorem r2239S2528N32 : Budget r2239Packed 2239 r2239Den 2528 32 2 := @join r2239Packed 2239 r2239Den 2528 16 16 1 1 r2239G158 r2239G159
private theorem r2239S2560N32 : Budget r2239Packed 2239 r2239Den 2560 32 2 := @join r2239Packed 2239 r2239Den 2560 16 16 1 1 r2239G160 r2239G161
private theorem r2239S2592N32 : Budget r2239Packed 2239 r2239Den 2592 32 2 := @join r2239Packed 2239 r2239Den 2592 16 16 1 1 r2239G162 r2239G163
private theorem r2239S2624N32 : Budget r2239Packed 2239 r2239Den 2624 32 3 := @join r2239Packed 2239 r2239Den 2624 16 16 1 2 r2239G164 r2239G165
private theorem r2239S2656N32 : Budget r2239Packed 2239 r2239Den 2656 32 4 := @join r2239Packed 2239 r2239Den 2656 16 16 2 2 r2239G166 r2239G167
private theorem r2239S2688N20 : Budget r2239Packed 2239 r2239Den 2688 20 1 := @join r2239Packed 2239 r2239Den 2688 16 4 1 0 r2239G168 r2239G169
private theorem r2239S2304N64 : Budget r2239Packed 2239 r2239Den 2304 64 7 := @join r2239Packed 2239 r2239Den 2304 32 32 5 2 r2239S2304N32 r2239S2336N32
private theorem r2239S2368N64 : Budget r2239Packed 2239 r2239Den 2368 64 4 := @join r2239Packed 2239 r2239Den 2368 32 32 2 2 r2239S2368N32 r2239S2400N32
private theorem r2239S2432N64 : Budget r2239Packed 2239 r2239Den 2432 64 4 := @join r2239Packed 2239 r2239Den 2432 32 32 2 2 r2239S2432N32 r2239S2464N32
private theorem r2239S2496N64 : Budget r2239Packed 2239 r2239Den 2496 64 4 := @join r2239Packed 2239 r2239Den 2496 32 32 2 2 r2239S2496N32 r2239S2528N32
private theorem r2239S2560N64 : Budget r2239Packed 2239 r2239Den 2560 64 4 := @join r2239Packed 2239 r2239Den 2560 32 32 2 2 r2239S2560N32 r2239S2592N32
private theorem r2239S2624N64 : Budget r2239Packed 2239 r2239Den 2624 64 7 := @join r2239Packed 2239 r2239Den 2624 32 32 3 4 r2239S2624N32 r2239S2656N32
private theorem r2239S2304N128 : Budget r2239Packed 2239 r2239Den 2304 128 11 := @join r2239Packed 2239 r2239Den 2304 64 64 7 4 r2239S2304N64 r2239S2368N64
private theorem r2239S2432N128 : Budget r2239Packed 2239 r2239Den 2432 128 8 := @join r2239Packed 2239 r2239Den 2432 64 64 4 4 r2239S2432N64 r2239S2496N64
private theorem r2239S2560N128 : Budget r2239Packed 2239 r2239Den 2560 128 11 := @join r2239Packed 2239 r2239Den 2560 64 64 4 7 r2239S2560N64 r2239S2624N64
private theorem r2239S2304N256 : Budget r2239Packed 2239 r2239Den 2304 256 19 := @join r2239Packed 2239 r2239Den 2304 128 128 11 8 r2239S2304N128 r2239S2432N128
private theorem r2239S2560N148 : Budget r2239Packed 2239 r2239Den 2560 148 12 := @join r2239Packed 2239 r2239Den 2560 128 20 11 1 r2239S2560N128 r2239S2688N20
private theorem r2239S2304N404 : Budget r2239Packed 2239 r2239Den 2304 404 31 := @join r2239Packed 2239 r2239Den 2304 256 148 19 12 r2239S2304N256 r2239S2560N148
theorem r2239Part3 : Budget r2239Packed 2239 r2239Den 2304 404 31 := r2239S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
