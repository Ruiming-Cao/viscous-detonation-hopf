import Round2uBatch0615Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0615G144 : Budget r0615Packed 615 r0615Den 2304 16 1 := by decide +kernel
private theorem r0615G145 : Budget r0615Packed 615 r0615Den 2320 16 1 := by decide +kernel
private theorem r0615G146 : Budget r0615Packed 615 r0615Den 2336 16 1 := by decide +kernel
private theorem r0615G147 : Budget r0615Packed 615 r0615Den 2352 16 1 := by decide +kernel
private theorem r0615G148 : Budget r0615Packed 615 r0615Den 2368 16 1 := by decide +kernel
private theorem r0615G149 : Budget r0615Packed 615 r0615Den 2384 16 1 := by decide +kernel
private theorem r0615G150 : Budget r0615Packed 615 r0615Den 2400 16 1 := by decide +kernel
private theorem r0615G151 : Budget r0615Packed 615 r0615Den 2416 16 1 := by decide +kernel
private theorem r0615G152 : Budget r0615Packed 615 r0615Den 2432 16 1 := by decide +kernel
private theorem r0615G153 : Budget r0615Packed 615 r0615Den 2448 16 1 := by decide +kernel
private theorem r0615G154 : Budget r0615Packed 615 r0615Den 2464 16 1 := by decide +kernel
private theorem r0615G155 : Budget r0615Packed 615 r0615Den 2480 16 1 := by decide +kernel
private theorem r0615G156 : Budget r0615Packed 615 r0615Den 2496 16 1 := by decide +kernel
private theorem r0615G157 : Budget r0615Packed 615 r0615Den 2512 16 1 := by decide +kernel
private theorem r0615G158 : Budget r0615Packed 615 r0615Den 2528 16 1 := by decide +kernel
private theorem r0615G159 : Budget r0615Packed 615 r0615Den 2544 16 1 := by decide +kernel
private theorem r0615G160 : Budget r0615Packed 615 r0615Den 2560 16 1 := by decide +kernel
private theorem r0615G161 : Budget r0615Packed 615 r0615Den 2576 16 1 := by decide +kernel
private theorem r0615G162 : Budget r0615Packed 615 r0615Den 2592 16 1 := by decide +kernel
private theorem r0615G163 : Budget r0615Packed 615 r0615Den 2608 16 1 := by decide +kernel
private theorem r0615G164 : Budget r0615Packed 615 r0615Den 2624 16 1 := by decide +kernel
private theorem r0615G165 : Budget r0615Packed 615 r0615Den 2640 16 1 := by decide +kernel
private theorem r0615G166 : Budget r0615Packed 615 r0615Den 2656 16 1 := by decide +kernel
private theorem r0615G167 : Budget r0615Packed 615 r0615Den 2672 16 1 := by decide +kernel
private theorem r0615G168 : Budget r0615Packed 615 r0615Den 2688 16 1 := by decide +kernel
private theorem r0615G169 : Budget r0615Packed 615 r0615Den 2704 4 0 := by decide +kernel
private theorem r0615S2304N32 : Budget r0615Packed 615 r0615Den 2304 32 2 := @join r0615Packed 615 r0615Den 2304 16 16 1 1 r0615G144 r0615G145
private theorem r0615S2336N32 : Budget r0615Packed 615 r0615Den 2336 32 2 := @join r0615Packed 615 r0615Den 2336 16 16 1 1 r0615G146 r0615G147
private theorem r0615S2368N32 : Budget r0615Packed 615 r0615Den 2368 32 2 := @join r0615Packed 615 r0615Den 2368 16 16 1 1 r0615G148 r0615G149
private theorem r0615S2400N32 : Budget r0615Packed 615 r0615Den 2400 32 2 := @join r0615Packed 615 r0615Den 2400 16 16 1 1 r0615G150 r0615G151
private theorem r0615S2432N32 : Budget r0615Packed 615 r0615Den 2432 32 2 := @join r0615Packed 615 r0615Den 2432 16 16 1 1 r0615G152 r0615G153
private theorem r0615S2464N32 : Budget r0615Packed 615 r0615Den 2464 32 2 := @join r0615Packed 615 r0615Den 2464 16 16 1 1 r0615G154 r0615G155
private theorem r0615S2496N32 : Budget r0615Packed 615 r0615Den 2496 32 2 := @join r0615Packed 615 r0615Den 2496 16 16 1 1 r0615G156 r0615G157
private theorem r0615S2528N32 : Budget r0615Packed 615 r0615Den 2528 32 2 := @join r0615Packed 615 r0615Den 2528 16 16 1 1 r0615G158 r0615G159
private theorem r0615S2560N32 : Budget r0615Packed 615 r0615Den 2560 32 2 := @join r0615Packed 615 r0615Den 2560 16 16 1 1 r0615G160 r0615G161
private theorem r0615S2592N32 : Budget r0615Packed 615 r0615Den 2592 32 2 := @join r0615Packed 615 r0615Den 2592 16 16 1 1 r0615G162 r0615G163
private theorem r0615S2624N32 : Budget r0615Packed 615 r0615Den 2624 32 2 := @join r0615Packed 615 r0615Den 2624 16 16 1 1 r0615G164 r0615G165
private theorem r0615S2656N32 : Budget r0615Packed 615 r0615Den 2656 32 2 := @join r0615Packed 615 r0615Den 2656 16 16 1 1 r0615G166 r0615G167
private theorem r0615S2688N20 : Budget r0615Packed 615 r0615Den 2688 20 1 := @join r0615Packed 615 r0615Den 2688 16 4 1 0 r0615G168 r0615G169
private theorem r0615S2304N64 : Budget r0615Packed 615 r0615Den 2304 64 4 := @join r0615Packed 615 r0615Den 2304 32 32 2 2 r0615S2304N32 r0615S2336N32
private theorem r0615S2368N64 : Budget r0615Packed 615 r0615Den 2368 64 4 := @join r0615Packed 615 r0615Den 2368 32 32 2 2 r0615S2368N32 r0615S2400N32
private theorem r0615S2432N64 : Budget r0615Packed 615 r0615Den 2432 64 4 := @join r0615Packed 615 r0615Den 2432 32 32 2 2 r0615S2432N32 r0615S2464N32
private theorem r0615S2496N64 : Budget r0615Packed 615 r0615Den 2496 64 4 := @join r0615Packed 615 r0615Den 2496 32 32 2 2 r0615S2496N32 r0615S2528N32
private theorem r0615S2560N64 : Budget r0615Packed 615 r0615Den 2560 64 4 := @join r0615Packed 615 r0615Den 2560 32 32 2 2 r0615S2560N32 r0615S2592N32
private theorem r0615S2624N64 : Budget r0615Packed 615 r0615Den 2624 64 4 := @join r0615Packed 615 r0615Den 2624 32 32 2 2 r0615S2624N32 r0615S2656N32
private theorem r0615S2304N128 : Budget r0615Packed 615 r0615Den 2304 128 8 := @join r0615Packed 615 r0615Den 2304 64 64 4 4 r0615S2304N64 r0615S2368N64
private theorem r0615S2432N128 : Budget r0615Packed 615 r0615Den 2432 128 8 := @join r0615Packed 615 r0615Den 2432 64 64 4 4 r0615S2432N64 r0615S2496N64
private theorem r0615S2560N128 : Budget r0615Packed 615 r0615Den 2560 128 8 := @join r0615Packed 615 r0615Den 2560 64 64 4 4 r0615S2560N64 r0615S2624N64
private theorem r0615S2304N256 : Budget r0615Packed 615 r0615Den 2304 256 16 := @join r0615Packed 615 r0615Den 2304 128 128 8 8 r0615S2304N128 r0615S2432N128
private theorem r0615S2560N148 : Budget r0615Packed 615 r0615Den 2560 148 9 := @join r0615Packed 615 r0615Den 2560 128 20 8 1 r0615S2560N128 r0615S2688N20
private theorem r0615S2304N404 : Budget r0615Packed 615 r0615Den 2304 404 25 := @join r0615Packed 615 r0615Den 2304 256 148 16 9 r0615S2304N256 r0615S2560N148
theorem r0615Part3 : Budget r0615Packed 615 r0615Den 2304 404 25 := r0615S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
